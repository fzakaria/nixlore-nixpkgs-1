From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eaphammer: init at 1.14.1
Date: Sat, 28 Sep 2024 22:57:48 +0000
Message-ID: <344298.c2381017140@nixpkgs.nixlore.dev>
In-Reply-To: <344298@nixpkgs.nixlore.dev>
References: <344298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344298#issuecomment-2381017140
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By running:
```
sudo ./result/bin/eaphammer --interface ens33
```
we get the read-only error:
```
[?] Am I root?
[*] Checking for rootness...
[*] I AM ROOOOOOOOOOOOT
[*] Root privs confirmed! 8D
[*] Saving current iptables configuration...
[*] Reticulating radio frequency splines...

[*] Using nmcli to tell NetworkManager not to manage ens33...

100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 1/1 [00:01<00:00,  1.00s/it]

[*] Success: ens33 no longer controlled by NetworkManager.
Traceback (most recent call last):
  File "/nix/store/6r12kmzkqb1xvs96rggsglmz01kdw90g-eaphammer-1.14.1/share/eaphammer/eaphammer", line 1218, in <module>
    reap_creds()
  File "/nix/store/6r12kmzkqb1xvs96rggsglmz01kdw90g-eaphammer-1.14.1/share/eaphammer/eaphammer", line 766, in reap_creds
    hostapd_conf.write()
  File "/nix/store/6r12kmzkqb1xvs96rggsglmz01kdw90g-eaphammer-1.14.1/share/eaphammer/core/hostapd_config.py", line 59, in write
    with open(self.path, 'w') as output_handle:
         ^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/nix/store/6r12kmzkqb1xvs96rggsglmz01kdw90g-eaphammer-1.14.1/share/eaphammer/tmp/hostapd-2024-09-29-00-56-27-ve2HlYzsunGiwcDKibYzOyljkmg64I7s.conf'
```
