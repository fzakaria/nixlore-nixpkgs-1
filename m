From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Tue, 07 May 2024 18:24:52 +0000
Message-ID: <274052.rc1592897892@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1592897892
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,278 @@
> [...]
> +  #endregion
> +
> +  #region Service configuration
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !(cfg.pantalaimon.enable && cfg.pantalaimon.passwordFile == null);
> +        message = "Specify pantalaimon.passwordFile";

```suggestion
        assertion = cfg.pantalaimon.enable -> cfg.pantalaimon.passwordFile != null;
        message = "Specifying services.draupnir.pantalaimon.passwordFile is a requirement to enable Pantalaimon.";
```

I think the *imply* (`->`) operator is more readable here
