From: "onlyhavecans" <onlyhavecans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: init at 0.27.0
Date: Mon, 17 Jun 2024 15:43:10 +0000
Message-ID: <306589.c2173748980@nixpkgs.nixlore.dev>
In-Reply-To: <306589@nixpkgs.nixlore.dev>
References: <306589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306589#issuecomment-2173748980
X-GitHub-Login: onlyhavecans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied this to my local to try it out: it compiles and all the fucntions work on the command line if rustic is also installed.
 
However, it fails inside the systemd units it creates with a "subscribe" because it cannot find restic. 
I tried to use `wrapProgram` but it still didn't find restic for some reason. I am a beginner with nix(os) so it could be I am still not groking how to use it

```
     wrapProgram $out/bin/resticprofile \
      --prefix PATH : ${lib.makeBinPath [ restic ]}
```
