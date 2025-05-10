From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sat, 10 May 2025 06:20:05 +0000
Message-ID: <361571.c2868472762@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2868472762
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@williamvds Thank you, I pulled, rebuilt, and I do see a systemd service for pihole FTL in `/etc/systemd/system`. However, I still have some difficulties loading. Here is the problem that `pihole-ftl-setup` reports during system rebuild:
```
systemd[1]: Starting Pi-hole FTL setup...
pihole-ftl-setup-start[2785159]: Please enter your password:
pihole-ftl-setup-start[2785188]: stty: 'standard input': Inappropriate ioctl for device
systemd[1]: pihole-ftl-setup.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: pihole-ftl-setup.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Pi-hole FTL setup.
```

How should I configure things so it doesn't ask for a password in a background service?

Then pihole-ftl also complained about a missing command:
```
pihole-FTL[...]: INFO: ########## FTL started on vulcan! ##########
pihole-FTL[...]: INFO: FTL branch: master
pihole-FTL[...]: INFO: FTL version: v6.1
pihole-FTL[...]: INFO: FTL commit: builtfromreleasetarball
pihole-FTL[...]: INFO: FTL date: 1970-01-01
pihole-FTL[...]: INFO: FTL user: pihole
pihole-FTL[...]: INFO: Compiled for x86_64 (compiled locally) using gcc (GCC) 14.2.1 20250322
pihole-FTL[...]: INFO: Parsed config file /etc/pihole/pihole.toml successfully
pihole-FTL[...]: WARNING: Unable to read PID from file: No such file or directory
pihole-FTL[...]: INFO: PID file does not exist or not readable
pihole-FTL[...]: INFO: No other running FTL process found.
pihole-FTL[...]: WARNING: Unable to write PID to file: Permission denied
pihole-FTL[...]: INFO: PID of FTL process: 2783237
pihole-FTL[...]: sh: line 1: ip: command not found
pihole-FTL[...]: sh: line 1: ip: command not found
```

Note that for testing I'm running pihole DNS at port 5353, and I indeed I see it there and can query it just fine:
```
[root@vulcan:/etc/nixos]# netstat -nl
Active Internet connections (only servers)
Proto Recv-Q Send-Q Local Address           Foreign Address         State
tcp        0      0 192.168.50.182:5353     0.0.0.0:*               LISTEN
tcp        0      0 127.0.0.1:5353          0.0.0.0:*               LISTEN
```

However, the web service is nowhere to be seen. I'm trying to enable it using:
```
    services.pihole-web = {
      enable = true;
      ports = [
        "9997r"
      ];
    };
```

Once I can resolve all of these issues, this is looking good to go in!
