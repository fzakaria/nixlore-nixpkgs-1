From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub, Attempt to free invalid pointer
Date: Tue, 19 Dec 2023 19:04:44 +0000
Message-ID: <275213.c1863326534@nixpkgs.nixlore.dev>
In-Reply-To: <275213@nixpkgs.nixlore.dev>
References: <275213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275213#issuecomment-1863326534
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supporting Unity 2019 in general is always tricky, as I believe by this point it is EOL, and thus lacks a lot of the necessary changes and updates included in newer Unity versions to be more compatible with modern Linux systems, at least in my limited experience.

It seems that in order to fix the invalid pointer issue, we do need to add the mentioned package specifically to LD_PRELOAD. This can be done in the main unityhub package, but I'm not sure if this can cause any other issues with newer versions. I haven't seen any alternative solutions though, but perhaps there are?

Looking at your crash log, nothing stands out to me immediately. Are you attempting to open an existing project? If so, could you try with a blank project, just to check if this is a project specific issue.

I personally haven't hit anything with missing fonts, but I don't think it's super feasible to include the MS fonts package alongside unityhub automatically. This could be another thing fixed in newer unity versions too perhaps
