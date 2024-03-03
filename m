From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Sun, 03 Mar 2024 20:36:40 +0000
Message-ID: <282912.c1975317486@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1975317486
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the "disable compress when `DEBUG`" stopped working for some reason. It was working previously, so I imagine there may be a bug on my end. I'm disabling the nixpkgs module with `disabledModules` and importing the module from your branch, which I'm also using as an overlay to provide the package. It says it is building version 3.2 of the package (as you can see in the store path), so I'm not sure what is going wrong here.

```
$ systemctl cat healthchecks | awk -F= '/EnvironmentFile/ { print $2; exit }' | xargs grep DEBUG
DEBUG=True
$ systemctl cat healthchecks | awk -F= '/ExecStartPre/ { print $2; exit }' | xargs grep compress
/nix/store/g30y9r2cld54bdm5pwkp1jmbzkr6dd83-healthchecks-3.2/opt/healthchecks/manage.py compress
```
