From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jtbl: init at 1.6.0
Date: Sun, 13 Oct 2024 10:17:30 +0000
Message-ID: <346699.rc1798225294@nixpkgs.nixlore.dev>
In-Reply-To: <346699.patch.00abb2f9316e@nixpkgs.nixlore.dev>
References: <346699@nixpkgs.nixlore.dev> <346699.patch.00abb2f9316e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346699#discussion_r1798225294
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jt/jtbl/package.nix b/pkgs/by-name/jt/jtbl/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "CLI tool to convert JSON and JSON Lines to terminal, CSV, HTTP, and markdown tables";
> +    homepage = "https://kellyjonbrazil.github.io/jtbl";
> +    downloadPage = "https://github.com/kellyjonbrazil/jtbl/releases/tag/${src.rev}";
> +    changelog = "https://github.com/kellyjonbrazil/jtbl/blob/${src.rev}/CHANGELOG";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ElliottSullingeFarrall ];

Nested `with`s should not be used.

```suggestion
  meta = {
    description = "CLI tool to convert JSON and JSON Lines to terminal, CSV, HTTP, and markdown tables";
    homepage = "https://kellyjonbrazil.github.io/jtbl";
    downloadPage = "https://github.com/kellyjonbrazil/jtbl/releases/tag/${src.rev}";
    changelog = "https://github.com/kellyjonbrazil/jtbl/blob/${src.rev}/CHANGELOG";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ElliottSullingeFarrall ];
```
