From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: Ensure the generated config isn't world-readable
Date: Thu, 16 Nov 2023 09:30:38 +0000
Message-ID: <267693.c1814081235@nixpkgs.nixlore.dev>
In-Reply-To: <267693@nixpkgs.nixlore.dev>
References: <267693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267693#issuecomment-1814081235
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, misread my ls output: it's only readable for wheel;

The ls output of that file alone does not tell you whether or not it is world readable. The containing directories also matter and if those are only readable by root, then that file could still not be read. But since you can ls on that file I assume, that the outer directory is not strict enough. Can you post the output of `stat /run/wpa_supplicant` and `stat /run/wpa_supplicant/wpa_supplicant.conf` ?

> I expect using umask is likely more robust w.r.t. future changes in the config-generation script, since it affects all files (temporary or not) generated during its execution

The problem I see with umask, and also chmod, is that those are imperative interventions. If we can get this issue resolved with declarative means, for example with `RuntimeDirectoryMode` than that would be a lot better.
