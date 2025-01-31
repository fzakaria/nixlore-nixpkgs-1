From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: init at 2.18.0
Date: Fri, 31 Jan 2025 22:25:08 +0000
Message-ID: <358030.c2628501774@nixpkgs.nixlore.dev>
In-Reply-To: <358030@nixpkgs.nixlore.dev>
References: <358030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358030#issuecomment-2628501774
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gshpychka 
> Thank you for this. How do y'all use it in practice, considering there isn't a qbittorrent module for declarative config. How do I specify `"${pkgs.vuetorrent}/var/www/vuetorrent"` - do you guys have your own modules with a declarative config?

I personally use it with docker, configured by nix. My config looks like this:

```nix
virtualisation.oci-containers.containers.qbit = {
	image = "lscr.io/linuxserver/qbittorrent:latest";
	ports = [ "6881:6881" "6881:6881/udp" ];
	volumes = [
		"/pool/config/qbit:/config"
		"/pool/downloads/qbit:/downloads"
		"${pkgs.vuetorrent}/share/vuetorrent:/vuetorrent:ro"
	];
};
```

Note: the changed path to the `vuetorrent` web folder - I moved it to `share/vuetorrent` instead of `var/www/vuetorrent` to follow nixpkgs convention.
