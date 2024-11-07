From: "phozzy" <phozzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: For Gitlab's registry's cert and key files belong to Gitlab, but the docker-registry runs from another user
Date: Thu, 07 Nov 2024 17:09:42 +0000
Message-ID: <354275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354275
X-GitHub-Login: phozzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I configure Gitlab server with registry enabled, I see the `docker-registry.service` service failing with the followin error:

```
docker-registry-start[911]: {"level":"fatal","msg":"configuring application: unable to configure authorization (token): unable to open token auth root certificate bundle file \"/var/lib/docker-registry/regCert.pem\": open /var/lib/docker-registry/regCert.pem: no such file or directory","time":"2024-11-07T15:03:09.943Z"}
```

When I check the path, I see that the files are there, but the owner of the files is `gitlab` user:

```
ll /var/lib/docker-registry/
total 8
drwxr-xr-x 3 docker-registry docker-registry   22 Nov  4 21:41 docker
-rw-r--r-- 1 gitlab          gitlab          1749 Nov  7 15:03 regCert.pem
-rw------- 1 gitlab          gitlab          3272 Nov  7 15:03 regKey.pem
```

I can see that the service, creating the cert and key files run successfully:

```
journalctl -u gitlab-registry-cert.service 
Nov 04 21:41:39 gitlab2 systemd[1]: Started gitlab-registry-cert.service.
Nov 04 21:41:39 gitlab2 gitlab-registry-cert-start[858]: ......+..+.+..+...+............+.+.........+...+........+....+..+.+..............+.+++++++++++++++++++++++++++++++++++++++++++++*......+......+...+..+....+...+++++++++++++++++++++++++++++++++++++++++++++*.......+......+......+....+...+...........+.......+...+..+..........+...+...........+...................+.....+.+..............................+........+...+...+.>
Nov 04 21:41:39 gitlab2 gitlab-registry-cert-start[858]: ....+...+......+++++++++++++++++++++++++++++++++++++++++++++*.....+..+.........................+......+...............+..+...+...+.+........+......+++++++++++++++++++++++++++++++++++++++++++++*...+..................+.+....................+.+...........+...+....+........+...+....+..+...................+......+...........+..........+..+.+..+............+.......+....>
Nov 04 21:41:39 gitlab2 gitlab-registry-cert-start[858]: -----
Nov 04 21:41:39 gitlab2 gitlab-registry-cert-start[976]: Certificate request self-signature ok
Nov 04 21:41:39 gitlab2 gitlab-registry-cert-start[976]: subject=CN=gitlab-issuer
Nov 04 21:41:39 gitlab2 systemd[1]: gitlab-registry-cert.service: Deactivated successfully.
Nov 04 21:41:39 gitlab2 systemd[1]: gitlab-registry-cert.service: Consumed 267ms CPU time, 4.6M memory peak, 1M read from disk.
```

I also found in the [source code](https://github.com/NixOS/nixpkgs/blob/7eee17a8a5868ecf596bbb8c8beb527253ea8f4d/nixos/modules/services/misc/gitlab.nix#L1220-L1223) that changes the ownership for these files.

I can see the the user that runs the docker-registry is [hard coded](https://github.com/NixOS/nixpkgs/blob/7eee17a8a5868ecf596bbb8c8beb527253ea8f4d/nixos/modules/services/misc/docker-registry.nix#L139).

I also see that docker-registry service [wants](https://github.com/NixOS/nixpkgs/blob/7eee17a8a5868ecf596bbb8c8beb527253ea8f4d/nixos/modules/services/misc/gitlab.nix#L1235-L1238) gitlab-registry-cert service.

So, I think, that gitlab-registry-cert service create cert and key files, then changes its ownership to gitlab user. But then docker-registry service can not access them, since it's running by a different user.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure Gitlab's registry with the following options:
```
services.gitlab.registry = {
      certFile = "${config.services.dockerRegistry.storagePath}/regCert.pem";
      keyFile = "${config.services.dockerRegistry.storagePath}/regKey.pem";
      enable = true;
      port = 5050;
      externalPort = 5050;
    };
```
3. Switch to the new configuration
4. Check status of gitlab-registry-cert and docker-registry services, check the key and cert files.

### Expected behavior
I expect that the docker-registry service is able to access the key and cert files and is up and running.

### Screenshots

### Additional context

### Notify maintainers

@mkg20001 @talyz 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241102.7ffd9ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/np74wqp8a8jzss4z38ch34mmivl6id9k-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354275
