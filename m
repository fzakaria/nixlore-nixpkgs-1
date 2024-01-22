From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Mon, 22 Jan 2024 09:42:13 +0000
Message-ID: <279426.c1903606826@nixpkgs.nixlore.dev>
In-Reply-To: <279426@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#issuecomment-1903606826
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I didn't comment clearly, it was done as a workaround that without it the insync doesn't work properly, causing the "/etc/mtab" weird error (see #282841).
> 
> I really don't know why it happens, since Insync is a blackbox 3rd binary that is super annoying to debug.

i thought some of the other changes were important -- perhaps not.

something like this i think would be better
```sh
if [[ $1 == "start" ]]; then
        no_deamon=0
        for var in "$@"
        do
                if [[ $var == --no-daemon ]]; then
                        no_deamon=1
                        break
                fi
        done
        if (($no_deamon == 0)); then
                echo "some message about /etc/mtab and pass in --no-deamon" >&2
        fi
fi

exec /path/to/program "$@"
```
