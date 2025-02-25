From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.github.copilot{-,-chat}: 1.{266.1363 -> 275.0}, 0.24.202502{0602 -> 1302}
Date: Tue, 25 Feb 2025 12:03:42 +0000
Message-ID: <384899.c2681738179@nixpkgs.nixlore.dev>
In-Reply-To: <384899@nixpkgs.nixlore.dev>
References: <384899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384899#issuecomment-2681738179
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the quick merge! Also, thanks for leaving that comment (https://github.com/NixOS/nixpkgs/commit/217d1f4de52b96fdc28e6b48c4559ec7d19c9d75) 
about `nix run nixpkgs#vsce --show github.copilot --json` because I had no
idea how to update VSCode extensions and was wondering how people do it, and
that comment helped me out a lot!

> We should try to find something equivalent with jq

I got you! We can do with `jq` by doing it like this:

```bash
nix run nixpkgs#vsce -- show github.copilot --json | jq 'first(
  .versions[] |
  select(
    (.properties // []) | any(
      .key == "Microsoft.VisualStudio.Code.Engine" and 
      .value == "^1.97.0"
    )
  )
) | .version'
```

_I don't really know `jq` that well and don't use it often, so let me know if
there's a better way to parse this!_

> We should do an update script based on it!

I like the idea and will look into creating one. I imagine the script would be
a Bash script, where the first argument is the extension name and the second is
the VSCode version. I timed both Nushell and Bash, and they took the same time
to retrieve the version, so it should be in Bash IMO

Any help is welcome!
