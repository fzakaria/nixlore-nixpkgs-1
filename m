From: "alexandrutocar" <alexandrutocar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig.hook: do not print empty lines in build output
Date: Mon, 21 Apr 2025 13:19:32 +0000
Message-ID: <400090.rc2052377486@nixpkgs.nixlore.dev>
In-Reply-To: <400090.patch.8b64942df039@nixpkgs.nixlore.dev>
References: <400090@nixpkgs.nixlore.dev> <400090.patch.8b64942df039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400090#discussion_r2052377486
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -16,7 +16,7 @@ function zigBuildPhase {
>          zigBuildFlags zigBuildFlagsArray
>  
>      echoCmd 'zig build flags' "${flagsArray[@]}"
> -    zig build "${flagsArray[@]}"
> +    TERM=dumb zig build "${flagsArray[@]}" --verbose

Adding the `--verbose` flag directly to the command feels a bit tacky and quite un-DRY, even though it appears to be the most straightforward, concise, and narrowly scoped solution. I don’t really see any reason why the build step shouldn’t be verbose. Without the `--verbose` flag, a successful build provides no output, which isn’t very informative (and this is my personal opinion).

While a more generalized or indirect approach (`zigDefaultFlagsArray`) would be ideal, right now this is only being used for CPU feature parity. I’m hesitant to touch other maintainers’ areas or make assumptions about where else the flag should be added.

Maybe it's due to my limited experience, but making three small edits seems like the minimal and least intrusive way to address what is essentially a cosmetic issue. I am wondering about your opinion.
