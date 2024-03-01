From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mihomo: init
Date: Fri, 01 Mar 2024 17:15:27 +0000
Message-ID: <287966.rc1509287714@nixpkgs.nixlore.dev>
In-Reply-To: <287966.r1911654092@nixpkgs.nixlore.dev>
References: <287966@nixpkgs.nixlore.dev> <287966.r1911654092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287966#discussion_r1509287714
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/clash-meta.nix b/nixos/modules/services/networking/clash-meta.nix
> @@ -0,0 +1,129 @@
> [...]
> +      description = "Clash.Meta daemon, A rule-based proxy in Go.";
> +      documentation = [ "https://wiki.metacubex.one/" ];
> +      requires = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig =
> +        {
> +          ExecStart = builtins.concatStringsSep " " [

```suggestion
          ExecStart = lib.concatStringsSep " " [
```

For better compatibility, I guess?
