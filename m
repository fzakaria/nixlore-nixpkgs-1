From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup script fails with '$'\r': command not found' error, preventing package builds
Date: Thu, 05 Sep 2024 13:28:41 +0000
Message-ID: <339726.c2331687695@nixpkgs.nixlore.dev>
In-Reply-To: <339726@nixpkgs.nixlore.dev>
References: <339726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339726#issuecomment-2331687695
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your `pstoufr2cpca` script does something weird and package does not build as is, because this:
```bash
    cp ${./pstoufr2cpca} $out/lib/cups/filter/
    chmod +x $out/lib/cups/filter/pstoufr2cpca
```
needs to be:
```bash
    cp ${./pstoufr2cpca} $out/lib/cups/filter/pstoufr2cpca
    chmod +x $out/lib/cups/filter/pstoufr2cpca
```
`${./pstoufr2cpca}` would interpolate to store path, so if you `cp` as you do it would become something like `0nvb5i5baka2hjba4nd0v43dm932mwck-pstoufr2cpca` and next line with `chmod` would fail.

About your error thought, I think something has windows newlines which nix can't handle.
Considering it builds fine for me by copy-pasting your code (and fixing problem above), I assume it's in `.nix` file for that package you wrote.

The only refs I could find:
https://stackoverflow.com/questions/78183326/how-to-fix-nix-build-failure-due-to-a-file-using-the-windows-way-to-break-line
https://discourse.nixos.org/t/what-could-cause-this-flake-to-fail-on-my-computer-and-succeed-on-another/41868/2
