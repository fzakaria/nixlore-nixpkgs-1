From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 01:27:43 +0000
Message-ID: <324911.c2274735320@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2274735320
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does't pass shellcheck atm.. Lot of things will pass shellcheck if you use them wrong e.g. Shellcheck won't show you all issues unless you resolve all things that it's complaining about already where if you disable some shellcheck warnings e.g.

Are.. are we using the same ShellCheck? I'm already using `writeShellApplication`, and I don't disable any warnings. There are no errors on my end.

> ![image](https://private-user-images.githubusercontent.com/11302521/356038988-8148a673-ab5a-416d-8af1-9e057735de79.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjMwNzk4NzIsIm5iZiI6MTcyMzA3OTU3MiwicGF0aCI6Ii8xMTMwMjUyMS8zNTYwMzg5ODgtODE0OGE2NzMtYWI1YS00MTZkLThhZjEtOWUwNTc3MzVkZTc5LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA4MDglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwODA4VDAxMTI1MlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWRiMWNhZWFjMTQ1ZTQyZWQyNWM5MGE1NWFiYzNiNzhkZjgwNmVhYmExZDI2YjM1ZDliYWExMmUzNjVhMjI3NTEmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.U9xzw0fwPiN3J47lxmE3-ufxBRvb76hAvCKp1mGl1Xw)

Well, yes, I expect that to fail, as Nix substitutes that value.
> 
> ![image](https://private-user-images.githubusercontent.com/11302521/356038861-9b57b85a-9f16-4fba-a8f2-8dcbf6a60632.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjMwNzk4NzIsIm5iZiI6MTcyMzA3OTU3MiwicGF0aCI6Ii8xMTMwMjUyMS8zNTYwMzg4NjEtOWI1N2I4NWEtOWYxNi00ZmJhLWE4ZjItOGRjYmY2YTYwNjMyLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA4MDglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwODA4VDAxMTI1MlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTc3M2ViMmM1MjRiNGRmODM4ODE5YjYzNjMyMDRlZmNkMzBhNDRjMzAzNjEzMjFmYjZjM2FlN2IyNjE5NmE1NmEmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.tQbncCvPrUHPpAi7aFQz8Jr_Kt2eIJsnIWCGoKgoKuE)

Now that is interesting. ShellCheck from `writeShellApplication` tells me that line is fine.

> I guess for small things it's kinda acceptable (wouldn't be for me), but you have around 110 lines of shell here.. with complexity grows risk for issues which is why i consider that actionable.

If you feel strongly about it, I'd be glad to do it!

As I mentioned, I'm already using `writeShellApplication`, but I don't understand how I should use `runtimeEnv`. In fact, I'm not even sure what exactly `runtimeEnv` is.

> In the question of: Do you want secureboot with xen even if it takes 50MiB on your /boot partition vs. 2 MiB without secureboot i am always taking secureboot, would think that other xen users would agree with me? 🤔
> At least in my environment where the risk of someone injecting malicious payload is considered realistic.

Of course, I didn't mean SecureBoot isn't a necessity here, but we should revisit this when Lanzaboote is merged into Nixpkgs. When that happens, I'll gladly build the full UKI, as I hope to use SecureBoot with Xen too!

> Disagree, comparing alpine linux vs debian/armbian packages and distro overall should provide good enough rationale.

Well, regardless of `sh`/`bash`, we use arrays here, which are a `bash`-only feature, and I'm not abandoning them. Please remember that I also need to maintain this for (hopefully) at least the next decade, so I need to understand what I'm maintaining. `bash` I can understand.

> e.g. if you are used to bash then you might do:
> 
> > ```bash
> > # Find SRCDIR from the pathname of this script
> > SRCDIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )"/.. && pwd )"
> > ```
> 
> and it might seem like a good solution as the added complexity in bash is basically making it appealing to use the built-in arrays, etc.. where in POSIX sh i've implemented it as:
> 
> > `srcDir="$(git rev-parse --show-toplevel)"`
This isn't a `bash` vs. `sh` thing. I already use `git rev-parse --show-toplevel` in the Xen update script for the package versions, which is also a `bash` script that uses arrays. The fact it's `bash` doesn't mean it has to be bad, it just means we get extra features to use. If you find any `bash`-isms that can be done more effectively in the xenBootBuilder script, please, do tell!
