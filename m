From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add support nftables backend
Date: Fri, 08 Aug 2025 18:46:49 +0000
Message-ID: <424422.c3168993211@nixpkgs.nixlore.dev>
In-Reply-To: <424422@nixpkgs.nixlore.dev>
References: <424422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424422#issuecomment-3168993211
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I don't do this often, but because it's outside of my expertise, I asked ChatGPT to figure the specific problem out for me and this was its response: https://chatgpt.com/share/68964520-be9c-8000-b497-9567e928d488

In fact, after adding the following snippet to my configuration, the guests now have an internet connection.
```nix
networking.firewall.interfaces."virbr0" = {
  allowedTCPPorts = [53];
  allowedUDPPorts = [53 67];
};
```

The question now is if this should be added by default when libvirt and nftables are enabled. Or if the mismatch should be fixed in the nftables backend. Or if virbr0 should be added to the trusted interfaces set.
