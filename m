From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] g3proxy: init at 1.10.4
Date: Thu, 30 Jan 2025 18:38:04 +0000
Message-ID: <378059.rc1936111280@nixpkgs.nixlore.dev>
In-Reply-To: <378059.patch.f0652b5dff0f@nixpkgs.nixlore.dev>
References: <378059@nixpkgs.nixlore.dev> <378059.patch.f0652b5dff0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378059#discussion_r1936111280
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/g3proxy.nix b/nixos/modules/services/networking/g3proxy.nix
> @@ -0,0 +1,93 @@
> [...]
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        ExecStart =
> +          let
> +            g3proxy-yaml = settingsFormat.generate "g3proxy.yaml" cfg.settings;
> +          in
> +          "${cfg.package}/bin/g3proxy --config-file ${g3proxy-yaml}";

```suggestion
          "${lib.getExe cfg.package} --config-file ${g3proxy-yaml}";
```
