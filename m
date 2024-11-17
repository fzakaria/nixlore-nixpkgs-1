From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keila: init at 0.15.1
Date: Sun, 17 Nov 2024 09:49:29 +0000
Message-ID: <296181.rc1845357088@nixpkgs.nixlore.dev>
In-Reply-To: <296181.patch.fc146a1e0685@nixpkgs.nixlore.dev>
References: <296181@nixpkgs.nixlore.dev> <296181.patch.fc146a1e0685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296181#discussion_r1845357088
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keila/mix_deps.nix b/pkgs/by-name/ke/keila/mix_deps.nix
> @@ -0,0 +1,896 @@
> [...]
> +        version = "${version}";
> +        sha256 = "a1e15a50d1887217de95f0b9b0793e32853f7c258a5cd227650889b38839fe9d";
> +      };
> +
> +      beamDeps = [];
> +    };
> +
> +    mjml = buildMix rec {

Currently fails to build with
```
== Compilation error in file lib/mjml/native.ex ==
** (MatchError) no match of right hand side value: {:error, :enoent}
    (rustler_precompiled 0.7.2) lib/rustler_precompiled.ex:1013: RustlerPrecompiled.write_metadata/2
    (rustler_precompiled 0.7.2) lib/rustler_precompiled.ex:209: RustlerPrecompiled.__using__/2
    lib/mjml/native.ex:32: (module)
```
