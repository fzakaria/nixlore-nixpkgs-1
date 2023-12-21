From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.39.10 -> 1.39.11
Date: Thu, 21 Dec 2023 10:18:03 +0000
Message-ID: <275597.c1866000049@nixpkgs.nixlore.dev>
In-Reply-To: <275597@nixpkgs.nixlore.dev>
References: <275597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275597#issuecomment-1866000049
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert as well 😅 and it fails for me with a different error, not sure why:
```
Succesfully restored project
Writing lockfile...
jq: parse error: Invalid numeric literal at line 1, column 7
```

I executed this with `--keep-sources` and I see that `deps.nix` is empty.
`excluded_list` contains some packages `106`, `nuget_pkgs` downloaded a lot of stuff: `2598 directories, 6267 files`, src is populated...

Edit: ah, so jq fails from within `nuget-to-nix` tool here: `nuget-to-nix "$tmp/nuget_pkgs" "$tmp/excluded_list" >> "$tmpFile"`.
Not sure which line though, whether it's before xq or after. Not sure as well why you have a different error 🤔
