From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: add options for ports and openFirewall
Date: Sat, 28 Sep 2024 18:53:40 +0000
Message-ID: <344586.c2380864571@nixpkgs.nixlore.dev>
In-Reply-To: <344586@nixpkgs.nixlore.dev>
References: <344586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344586#issuecomment-2380864571
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the input, @techknowlogick!

Based on the recent feedback, I made some changes to my PR as a suggestion for further discussion on how to handle this best. The following changes were made:

- The ports are now set to their respective values (i.e., 80/443) by default, but still allow being set to null.
- The global port options are only added to the generated Caddyfile if they are non-null and differ from their respective default values (to handle the potential breaking change of existing configs)
- The UDP port is now opened as well if openFirewall is set to true
- An additional node has been added to openFirewall saying that non-standard ports need to be opened manually

This may not be the ideal solution for all use cases, but when looking at existing NixOS modules (e.g., samba), it seems that opening the standard/default ports for a service is also done elsewhere.

I also thought about the suggestion of allowing users to specify the desired tcp/udp ports manually, but that would mean that we (i) duplicate the firewall module and (ii) require them to change the ports in two places (in the Caddyfile and in the firewall). If desired I could add another option (e.g., `extraTCPPorts` and `extraUDPPorts`), but I would argue that these more advanced use cases are better fitted by setting the options manually at the right places.

Again, I very much understand if this causes more problems than solutions, I just wanted to propose another alternative 😄
