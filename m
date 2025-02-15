From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix: add option to preface remote machines with a comment
Date: Sat, 15 Feb 2025 20:23:01 +0000
Message-ID: <374360.c2661088212@nixpkgs.nixlore.dev>
In-Reply-To: <374360@nixpkgs.nixlore.dev>
References: <374360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374360#issuecomment-2661088212
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I recently ran into an issue where I wasn't able to use the DNS hostname of a machine inside the /etc/nix/machines file. Nothing to do with NixOS or Nix itself, just a weird networking setup I was in. This meant I had to use the plain IPv4 and IPv6 addresses of those machines in these files.
> 
> I still like to have some reference to what these machines are, so I've always put a comment above the remote machine line with the DNS name of the machine, and then use the hostName option for the IP address.

I had a comparable problem that I solved by defining a host in the SSH client configuration:

```
nix.buildMachines = [
  {
    hostName = "belgium.powerfulmachines.mydomain.tld";
   # …
  }
];

programs.ssh.extraConfig = ''
  Host belgium.powerfulmachines.mydomain.tld
    Hostname 192.168.0.222
'';
```

Also works if the SSH service listens on a non‐standard port.
