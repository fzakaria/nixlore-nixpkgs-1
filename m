From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tg-archive: init at 1.1.3
Date: Wed, 10 Apr 2024 14:10:44 +0000
Message-ID: <303121.rc1559519278@nixpkgs.nixlore.dev>
In-Reply-To: <303121.patch.aa4afc89317e@nixpkgs.nixlore.dev>
References: <303121@nixpkgs.nixlore.dev> <303121.patch.aa4afc89317e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303121#discussion_r1559519278
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tg-archive/package.nix b/pkgs/by-name/tg/tg-archive/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A tool for exporting Telegram group chats into static websites like mailing list archives";
> +    homepage = "https://github.com/knadh/tg-archive";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pacien ];
> +    mainProgram = "tg-archive";

```suggestion
  meta = {
    description = "A tool for exporting Telegram group chats into static websites like mailing list archives";
    homepage = "https://github.com/knadh/tg-archive";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ pacien ];
    mainProgram = "tg-archive";
```

using `with lib;` is discouraged #208242
