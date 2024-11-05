From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: init at 0.9.0, add module
Date: Tue, 05 Nov 2024 17:56:43 +0000
Message-ID: <350730.rc1829789013@nixpkgs.nixlore.dev>
In-Reply-To: <350730.patch.838a9fd7f87b@nixpkgs.nixlore.dev>
References: <350730@nixpkgs.nixlore.dev> <350730.patch.838a9fd7f87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350730#discussion_r1829789013
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whoogle-search/package.nix b/pkgs/by-name/wh/whoogle-search/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    inherit (nixosTests) whoogle-search;
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/benbusby/whoogle-search";
> +    description = "A self-hosted, ad-free, privacy-respecting metasearch engine";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ malte-v ];

```suggestion
  meta = {
    homepage = "https://github.com/benbusby/whoogle-search";
    description = "A self-hosted, ad-free, privacy-respecting metasearch engine";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ malte-v ];
    mainProgram = "whoogle-search";
```
