From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lokinet useLocally messes up DNS
Date: Sat, 27 Jan 2024 20:35:52 +0000
Message-ID: <275512.c1913328784@nixpkgs.nixlore.dev>
In-Reply-To: <275512@nixpkgs.nixlore.dev>
References: <275512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275512#issuecomment-1913328784
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After several days of testing, I have come to this conclusion, Lokinet and OpenNic DNS do not play well together.

To use Lokinet, it must be the First nameserver in /etc/resolv.conf or systemd-resolved, before OpenNic servers. Otherwise Lokinet addresses will not resolve.

To use OpenNic servers, then they must come first before Lokinet. Otherwise OpenNic addresses will not resolve.


So for now my solution is this:

Use OpenNic servers in /etc/resolv.conf

Whenever I want to access Lokinet servers, then I manually edit /etc/resolv.conf and insert `nameserver 127.3.2.1` as the first nameserver. Access Lokinet addresses as desired. When finished, then I manually remove the `nameserver 127.3.2.1`

I assume such behavior can't be achieved declaratively, so I believe this issue is closed.
