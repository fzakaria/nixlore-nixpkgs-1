From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhue-cli: init at 0.18
Date: Thu, 22 May 2025 02:12:14 +0000
Message-ID: <402853.rc2101484585@nixpkgs.nixlore.dev>
In-Reply-To: <402853.patch.a67742ffb565@nixpkgs.nixlore.dev>
References: <402853@nixpkgs.nixlore.dev> <402853.patch.a67742ffb565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402853#discussion_r2101484585
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openhue-cli/package.nix b/pkgs/by-name/op/openhue-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/openhue/openhue-cli/releases/tag/${finalAttrs.version}";
> +    description = "CLI for interacting with Philips Hue smart lighting systems";
> +    homepage = "https://github.com/openhue/openhue-cli";
> +    mainProgram = "openhue";
> +    maintainers = with maintainers; [ madeddie ];
> +    license = licenses.asl20;

```suggestion
  meta = {
    changelog = "https://github.com/openhue/openhue-cli/releases/tag/${finalAttrs.version}";
    description = "CLI for interacting with Philips Hue smart lighting systems";
    homepage = "https://github.com/openhue/openhue-cli";
    mainProgram = "openhue";
    maintainers = with lib.maintainers; [ madeddie ];
    license = lib.licenses.asl20;
```
