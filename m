From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.100.1 -> 1.101.2
Date: Mon, 14 Jul 2025 14:29:38 +0000
Message-ID: <424639.rc2205092068@nixpkgs.nixlore.dev>
In-Reply-To: <424639.rc2204695952@nixpkgs.nixlore.dev>
References: <424639@nixpkgs.nixlore.dev> <424639.rc2204695952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424639#discussion_r2205092068
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,18 +17,18 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "n8n";
> -  version = "1.100.1";
> +  version = "1.101.2";

I have installed gh and ran `nixpkgs-review pr 425104`.

resolved
I get this output:
```console
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: hash mismatch in fixed-output derivation '/nix/store/ik1yfx19l3a05ax1q7ad5igj4l8mwqc8-n8n-pnpm-deps.drv':
         specified: sha256-3Dob4GLTyM6QbdWQBIfC/5rSlM1olYsAFwHS3zwxCj0=
            got:    sha256-LierbGPkVIy5/2vtBl94TQcSpmNX9OUDMntDdo5BeiU=
error: 1 dependencies of derivation '/nix/store/bzvcr55557wnz8bn4pjrzdbq7azlypgd-n8n-1.103.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b899k5zs93vcnqi1jnm38qvizpnsy28r-review-shell.drv' failed to build
```
But I had found the hash from:
```console
$ nix shell nixpkgs#nix-prefetch-github.out -c nix-prefetch-github --rev "n8n@1.103.0" n8n-io n8n
{
    "owner": "n8n-io",
    "repo": "n8n",
    "rev": "f1e03ab6b1f84fd79518d2a888ffbe70aa0aafc6",
    "hash": "sha256-3Dob4GLTyM6QbdWQBIfC/5rSlM1olYsAFwHS3zwxCj0="
}
```
edit: oh, got it, I added the n8n hash to the pnpm version, will fix it now.

I renamed pnpm_10 in pnpm because the former doesn't exist anymore in https://search.nixos.org/

Running `nix-build -A n8n` from the root of the repo, it passed after a while.
Then used `nixpkgs-review pr 425104` and posted the result.
I ran n8n from `./result/bin/n8n` and it opened fine.

Ran `nix-build --attr pkgs.n8n.passthru.tests` and all tests seem to have passed.
```
...
machine # 14:55:57.032977 [0-0] == Info: [WRITE] [OUT] done
machine # 14:55:57.035347 [0-0] == Info: [READ] client_reset, clear readers
machine # 14:55:57.038536 [0-0] == Info: Connection #0 to host localhost left intact
machine: (finished: must succeed: curl --fail -vvv http://localhost:5678/, in 0.97 seconds)
machine: must succeed: grep -qF http://example.com /etc/systemd/system/n8n.service
machine: (finished: must succeed: grep -qF http://example.com /etc/systemd/system/n8n.service, in 0.02 seconds)
(finished: run the VM test script, in 50.59 seconds)
test script finished in 50.62s
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.02 seconds)
/nix/store/dszwi8wyl0frh68ks75iim9dyd7338lp-vm-test-run-n8n
```
I see the 4 pending checks in my PR as well :thinking:
