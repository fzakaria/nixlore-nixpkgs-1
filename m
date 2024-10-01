From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt does not start: ModuleNotFoundError: No module named 'openshot'
Date: Tue, 01 Oct 2024 08:44:41 +0000
Message-ID: <345314.c2385159250@nixpkgs.nixlore.dev>
In-Reply-To: <345314@nixpkgs.nixlore.dev>
References: <345314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345314#issuecomment-2385159250
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this script before to do a date based bisect from the nixpkgs root folder after cloning it:

```
startdate=$1
enddate=$2

# date format is 'YYYY-MM-DD'
c1=$(git log --before $startdate --format='format:%H' | head -n1)
c2=$(git log --after $enddate --format='format:%H' | head -n1)

echo $c1
echo $c2

git bisect start
git bisect bad $c2
git bisect good $c1
git bisect run nix run .#openshot-qt
```

for the bad commit that should work fine but not sure whether you need a slightly different command line option for the good so that it doesn't hang when it works. I don't have time, compute and disk space to do it :\ 

Also, I don't really understand where the `openshot` library comes from. Is it from `libopenshot` or is it within the package?

Maybe @AndersonTorres knows better since he is tagged as maintainer.
