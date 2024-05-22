From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datatrove: init at 0.2.0
Date: Wed, 22 May 2024 22:21:51 +0000
Message-ID: <311867.rc1610737960@nixpkgs.nixlore.dev>
In-Reply-To: <311867.patch.cbf635795d2c@nixpkgs.nixlore.dev>
References: <311867@nixpkgs.nixlore.dev> <311867.patch.cbf635795d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311867#discussion_r1610737960
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/datatrove/package.nix b/pkgs/by-name/da/datatrove/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pythonImportsCheck = [ "datatrove" ];
> +  meta = with lib; {
> +    description = "Set of platform-agnostic customizable pipeline processing blocks for data processing";
> +    homepage = "https://github.com/huggingface/datatrove";
> +    changelog = "https://github.com/huggingface/datatrove/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ luftmensch-luftmensch ];
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "Set of platform-agnostic customizable pipeline processing blocks for data processing";
    homepage = "https://github.com/huggingface/datatrove";
    changelog = "https://github.com/huggingface/datatrove/releases/tag/v${version}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
    platforms = lib.platforms.all;
```
