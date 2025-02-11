From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: don't add hostname / FQDN entries to `/etc/hosts`
Date: Tue, 11 Feb 2025 13:42:59 +0000
Message-ID: <380987.c2650867013@nixpkgs.nixlore.dev>
In-Reply-To: <380987@nixpkgs.nixlore.dev>
References: <380987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380987#issuecomment-2650867013
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying out this change, and the first thing I've noticed is that the following test, that I've been using to check that applications are able to look up their FQDN, now only passes because of the default `virtualisation.vlans`:

```nix
nixosTest {
  name = "getaddrinfo";

  nodes.machine = {
    environment.systemPackages = [ pkgs.python3 ];

    networking.hostName = "ahost";
    networking.domain = "adomain";
    # virtualisation.vlans = [];

    services.resolved.enable = true;
  };

  testScript = ''
    machine.wait_for_unit('nss-lookup.target')

    machine.succeed("""python3 -c '
    import socket
    for (_, _, _, name, _) in socket.getaddrinfo(socket.gethostname(), None, family=socket.AF_INET, proto=socket.IPPROTO_TCP, flags=socket.AI_CANONNAME):
      if name:
        exit(name != \"ahost.adomain\")
    exit(2)
    ' >&2""")
  '';
}
```

If I uncomment the `virtualisation.vlans` line, the test now fails.  Previously, it passed regardless.  Is this expected?
