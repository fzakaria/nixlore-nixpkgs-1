From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hermit-fb: init at 0-unstable-2024-05-01
Date: Sun, 17 Nov 2024 17:40:53 +0000
Message-ID: <265212.rc1845547052@nixpkgs.nixlore.dev>
In-Reply-To: <265212.patch.cd59ae0c53d9@nixpkgs.nixlore.dev>
References: <265212@nixpkgs.nixlore.dev> <265212.patch.cd59ae0c53d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265212#discussion_r1845547052
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hermit-fb/package.nix b/pkgs/by-name/he/hermit-fb/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  meta = with lib; {
> +
> +    description = "Launch x86_64 programs deterministically on specific CPUs that can control execution";
> +    longDescription = "Hermit launches linux x86_64 programs in a special, hermetically isolated sandbox to control their execution. Hermit translates normal, nondeterministic behavior, into deterministic, repeatable behavior. This can be used for various applications, including replay-debugging, reproducible artifacts, chaos mode concurrency testing and bug analysis";
> +    homepage = "https://github.com/facebookexperimental/hermit.git";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    mainProgram = "hermit";

```suggestion
    mainProgram = "hermit";
    platforms = [ "x86_64-linux" ];
```
