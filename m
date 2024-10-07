From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Onlyoffice does not support local IPs out-of-the-box
Date: Mon, 07 Oct 2024 01:03:38 +0000
Message-ID: <346978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346978
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On a default installation of ONLYOFFICE



The following log results

```
Oct 06 20:43:32 nixnas onlyoffice-wrapper[549838]: [2024-10-06T20:43:32.104] [ERROR] [localhost] [check_117742638] [userId] nodeJS - error downloadFile:url=https://nextcloud.myinternaldomain.net/apps/onlyoffice/empty?doc=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJhY3Rpb24iOiJlbXB0eSJ9.62vbWoAZetepMsAdhPz6g4Gxnow9p_d3sT8Baix2SX0;attempt=3;code:null;connect:null Error: DNS lookup 10.1.1.3(family:4, host:nextcloud.myinternaldomain.net) is not allowed. Because, It is private IP address.

```

On the ONLYOFFICE [forums](https://forum.onlyoffice.com/t/how-to-allow-private-ip-to-access-onlyoffice-documentserver/5755) it is noted


> Locate default.json config in /etc/onlyoffice/documentserver inside the Docker container with Document Server first.
>     To connect to the container use command docker exec -it [ID] bash where [ID] is the ID of Document Server container. To enlist all running containers use docker ps.
> 
> Then in the default.json config locate this section:
> 
> 			"request-filtering-agent" : {
> 				"allowPrivateIPAddress": false,
> 				"allowMetaIPAddress": false
> 			},
> 
> Change values false to true like that to allow these parameters:
> 
> 			"request-filtering-agent" : {
> 				"allowPrivateIPAddress": true,
> 				"allowMetaIPAddress": true
> 			},
> 
> 
> 



### Steps To Reproduce
Steps to reproduce the behavior:
1.
```
onlyoffice = {
      enable = true;
      hostname = "nixnas";
    }; 
```
2. Access locally (10.1.1.3 per example, which is nix nextcloud/onlyoffice host) 
3. Error

### Expected behavior
Would appreciate an option to switch to above values per forum post
`onlyoffice.allowlocalIPs, default = false`
maybe?
### Screenshots
![Screenshot_20241006_205720](https://github.com/user-attachments/assets/04799e0b-b310-4cc5-98a0-2848dc20e073)
And see journalctl log above

### Additional context
N/a

### Notify maintainers

Onlyoffice:
@SuperSandro2000 

Nextcloud:
Not needed?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```fetching path input 'path:/nix/store/sdzpqjwx7pdx6lsq6llyfqqf7hspp83c-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.10, NixOS, 24.11 (Vicuna), 24.11.20241004.bc947f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cfl6rqw64ndbh2m0qapg410jf4xmycia-lix-2.91.0/share`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/sdzpqjwx7pdx6lsq6llyfqqf7hspp83c-source`


```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346978
