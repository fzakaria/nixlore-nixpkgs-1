From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Mon, 16 Dec 2024 09:14:03 +0000
Message-ID: <359145.c2545017512@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2545017512
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the approach to convert them to LE in the `postBuild`, one should be careful that `iconv` doesn't do any sort of checking, so `iconv -f UTF-16BE -t UTF-16LE` will convert UTF-16BE files to UTF-16LE, but also UTF-16LE files to UTF16-BE. One could imagine something like:
```sh
find $out -name '*.ps1' -print | while read -r file; do
  case $(file --brief --mime-encoding "$file") in
    utf-16be) ${iconv}/bin/iconv -f UTF-16BE -t UTF16LE "$file" > tmp && mv tmp "$file" ;;
    *) ;;
  esac
done
```
