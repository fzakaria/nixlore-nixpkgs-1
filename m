From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak cannot find system fonts
Date: Sun, 19 Apr 2026 12:36:20 +0000
Message-ID: <345517.c4275912184@nixpkgs.nixlore.dev>
In-Reply-To: <345517@nixpkgs.nixlore.dev>
References: <345517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345517#issuecomment-4275912184
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What worked for me is this little bash script:
```bash
for i in $(ls ~/.var/app/); do                                                                                                                                                                                                             
	flatpak run --command=fc-cache $i -f -v
done
```
this updates the font cache for every flatpak installed
