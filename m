From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parole: "The stream is taking too much time to load"
Date: Wed, 17 Apr 2024 05:31:50 +0000
Message-ID: <304308.c2060385476@nixpkgs.nixlore.dev>
In-Reply-To: <304308@nixpkgs.nixlore.dev>
References: <304308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304308#issuecomment-2060385476
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so here is the problem,

after `resholve` the script looks like this `cat /run/current-system/sw/bin/xdg-screensaver | grep -C 10 'lockfile()'`: 

```bash
# blah blah blah

lockfile()
{
  if [ -n "lockfile" ] ; then
     lockfile -1 -l 10 -s 3 "$screensaver_file".lock
  else
     # blah blah blah
  fi
}

# blah blah blah
```


So there is a `lockfile` function in the `xdg-screensaver` and inside the function we are running `lockfile -1 -l 10 -s 3 "$screensaver_file".lock`, that is a infinite recursion.

This is probably due to https://github.com/NixOS/nixpkgs/commit/cee13123c01af4538ee85a683f52794b8e0b5bd6 we have `fix."$lockfile_command" = [ "lockfile" ];`

(If anyone has fast computer please feel free to PR, otherwise it might take me a while to do that)
