From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Mon, 25 Nov 2024 22:59:10 +0000
Message-ID: <358116.c2499205411@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2499205411
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize `nix log /nix/store/blbb8bhxqhpaif73xqnw0n0msf3k5fhl-libgit2-1.8.4` would provide the hydra log and that this is on current master.

diffing the outputs from the hydra and and local-built, besides the libgit2.a differing, the `propagated-build-inputs` on hydra is missing the good parts that point to `libgit2`.

```diff
--- result-dev/nix-support/propagated-build-inputs	1969-12-31 16:00:01.000000000 -0800
+++ local-built/result-dev/nix-support/propagated-build-inputs	1969-12-31 16:00:01.000000000 -0800
@@ -1 +1 @@
-/nix/store/5b7ddkjx3bp5yv3rf172dqp6f2957l2g-libiconv-107-dev 
\ No newline at end of file
+/nix/store/5b7ddkjx3bp5yv3rf172dqp6f2957l2g-libiconv-107-dev  /nix/store/sbrs050xq1vjxcbcji66rfl81njwdmrv-libgit2-1.8.4-lib /nix/store/hzzb6p3nxrkypcxkkha8a3qx4l3fa33j-libgit2-1.8.4
\ No newline at end of file
```
