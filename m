From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: 0.7.1 -> 0.7.2
Date: Sun, 26 May 2024 22:24:23 +0000
Message-ID: <314874.rc1615339563@nixpkgs.nixlore.dev>
In-Reply-To: <314874.patch.4911cf572e87@nixpkgs.nixlore.dev>
References: <314874@nixpkgs.nixlore.dev> <314874.patch.4911cf572e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314874#discussion_r1615339563
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/hardcode-dependencies.patch b/pkgs/tools/graphics/mangohud/hardcode-dependencies.patch
> @@ -12,18 +12,18 @@ index 7379af1..4eef3fe 100644
> [...]
>       std::string result;
> -+
>  +    char* originalPath = getenv("PATH");
>  +    setenv("PATH", "@path@", 1);
> -     std::unique_ptr<FILE, decltype(&pclose)> pipe(popen(command.c_str(), "r"), pclose);
>  +    setenv("PATH", originalPath, 1);
> +     auto deleter = [](FILE* ptr){ pclose(ptr); };
> +     std::unique_ptr<FILE, decltype(deleter)> pipe(popen(command.c_str(), "r"), deleter);

`PATH` should only be restored to `originalPath` after the call to `popen`, otherwise this patch won't have any functional difference.
