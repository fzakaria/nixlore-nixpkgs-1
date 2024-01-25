From: "Sleepful" <Sleepful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb: Access denied for user 'mysql'@'localhost' (using password: NO)
Date: Thu, 25 Jan 2024 23:21:55 +0000
Message-ID: <283886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283886
X-GitHub-Login: Sleepful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I tried installing mariadb package, the `mysql.service` does not start

### Steps To Reproduce
Steps to reproduce the behavior:

This is my `configuration.nix`

```
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
  };

  users.users.me = {
    packages = [ pkgs.mariadb ];
  }; 

```

I expect this to start the service fine, minimal config, I had a hard time finding a mistake on my end. 


### ERROR MSG

```
Jan 25 18:39:20 ec2-NixOS mysql-start[79298]: 2024-01-25 18:39:19 0 [Note] /nix/store/nlbignr466wazjka36ds9z49wwji4njq-mariadb-server-10.6.15/bin/mysqld: ready for connections.
Jan 25 18:39:20 ec2-NixOS mysql-start[79298]: Version: '10.6.15-MariaDB'  socket: '/run/mysqld/mysqld.sock'  port: 3306  MariaDB Server
Jan 25 18:39:30 ec2-NixOS mysql-start[79298]: 2024-01-25 18:39:29 3 [Warning] Access denied for user 'mysql'@'localhost' (using password: NO)
Jan 25 18:39:32 ec2-NixOS mysql-post-start[79331]: ERROR 1045 (28000): Access denied for user 'mysql'@'localhost' (using password: NO)
Jan 25 18:39:30 ec2-NixOS systemd[1]: mysql.service: Control process exited, code=exited, status=1/FAILURE
```

might relate to this, maybe not https://github.com/NixOS/nixpkgs/issues/12882

### Notify maintainers


@orivej

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

#### TODO

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283886
