From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: Ensure the generated config isn't world-readable
Date: Wed, 15 Nov 2023 21:28:00 +0000
Message-ID: <267693.c1813285893@nixpkgs.nixlore.dev>
In-Reply-To: <267693@nixpkgs.nixlore.dev>
References: <267693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267693#issuecomment-1813285893
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume that you mean the configuration file as defined above: 
`finalConfig = ''"$RUNTIME_DIRECTORY"/wpa_supplicant.conf'';`

That in combination with `serviceConfig.RuntimeDirectoryMode = "700";` would let me believe, that it should already be only readable by root. So the file is currently world-readable?

If that is the case then also, since we know exactly which file to address, should we use `chmod`  on that file, rather than using `umask` and then reverting back the `umask`?
