From: "RedEtherbloom" <RedEtherbloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Sat, 08 Feb 2025 00:07:57 +0000
Message-ID: <370468.c2644354017@nixpkgs.nixlore.dev>
In-Reply-To: <370468@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#issuecomment-2644354017
X-GitHub-Login: RedEtherbloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you paste the exact command you're using to run SillyTavern @wrvsrx ? I've tried to follow your instructions, but it's not working.
What I've done:
1. Copy config.yaml from default/
2. Modify cookieSecret
3. Run sillytavern in the folder with the config.yaml via _sillytavern --dataRoot <absolute path to my fresh dataroot folder>_

I receive the same error as @reactorhype.
I've skimmed over the network traffic in firefox, the loading process works until it reaches the _getSettings_ function, which fires a Post request to _/api/settings/get_, receiving an internal server error, which cause the refresh loop.
Unfortunately SillyTavern isn't throwing an error on the command line and I'm still searching for debug flags.

Potential source of the discrepancy: Did your dataRoot preexist or did you create a fresh one as well?
Update: Installed SillyTavern with local dev-flake and copied it's dataRoot. No change, doesn't seem to be a problem with fresh dataRoots.
