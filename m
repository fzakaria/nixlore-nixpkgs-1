From: "hackrdotsh" <hackrdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-cursor: missing entries to install `cursor` and `code` commands on NixOS
Date: Sun, 27 Apr 2025 19:07:54 +0000
Message-ID: <402342.c2833597897@nixpkgs.nixlore.dev>
In-Reply-To: <402342@nixpkgs.nixlore.dev>
References: <402342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402342#issuecomment-2833597897
X-GitHub-Login: hackrdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone else that's here looking for a temporary workaround, in nushell I simply define the following:

```nu
def code [...args: string] {
  # replace ~/.nix-profile/bin/cursor with your instance of cursor's install path. Mine is installed via home-manager hence the path
  if $args == null or $args == [] {
    bash -c $"nohup ~/.nix-profile/bin/cursor >/dev/null 2>&1 &"
  } else {
    bash -c $"nohup ~/.nix-profile/bin/cursor ($args | str join ' ') >/dev/null 2>&1 &"
  }
}
```

which can then be used normally
```bash
code ../path/to/some/folder/or/file
```
