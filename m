From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Wed, 20 Dec 2023 17:37:08 +0000
Message-ID: <271427.rc1433004315@nixpkgs.nixlore.dev>
In-Reply-To: <271427.patch.5905b7b40d2d@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.patch.5905b7b40d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1433004315
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook preInstall
> +
> +    install -D -m 0750 check_mk_agent -t $out/bin/
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = nixosTests.librensm-agent;

```
error: attribute 'librensm-agent' missing

       at /dev/shm/nixpkgs-review/pr-271427/nixpkgs/pkgs/by-name/li/librenms-agent/package.nix:23:20:

           22|
           23|   passthru.tests = nixosTests.librensm-agent;
             |                    ^
           24|
       Did you mean librenms-agent?
```

```suggestion
  passthru.tests = nixosTests.librenms.agent;
```
