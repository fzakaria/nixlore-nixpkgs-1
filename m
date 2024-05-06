From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPackages.committed: init at 1.0.20
Date: Mon, 06 May 2024 13:12:25 +0000
Message-ID: <309555.rc1590996165@nixpkgs.nixlore.dev>
In-Reply-To: <309555.patch.89bf810b12c0@nixpkgs.nixlore.dev>
References: <309555@nixpkgs.nixlore.dev> <309555.patch.89bf810b12c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309555#discussion_r1590996165
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  cargoSha256 = "sha256-aqQBkrYI3GGz3qPX6vnoXhEa+BGDbbfZIhmwcQA9qJc=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/crate-ci/committed";
> +    description = " Nitpicking commit history since beabf39 ";
> +    mainProgram = "committed";
> +    license = with licenses; [ mit asl20 ];
> +    maintainers = with maintainers; [ nydragon ];

```suggestion
  meta = {
    homepage = "https://github.com/crate-ci/committed";
    description = " Nitpicking commit history since beabf39 ";
    mainProgram = "committed";
    license = with lib.licenses; [
      mit
      asl20
    ];
    maintainers = with lib.maintainers; [ nydragon ];
```
