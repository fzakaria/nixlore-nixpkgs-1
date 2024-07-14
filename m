From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 21:38:41 +0000
Message-ID: <326785.c2227490410@nixpkgs.nixlore.dev>
In-Reply-To: <326785@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#issuecomment-2227490410
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Smaug123, yes, sorry for the confusion. We can `install` or `cp` before running `zip` (https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677199548) or use `--output-file` but run `install` on exit code 12.
```bash
zip "$src" --temp-path "$TMPDIR" --output-file "$out" --delete .signature.p7s || {
  (( $? == 12 ))
  install -Dm644 "$src" "$out"
}
```
