From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: change position acmeLocation in nginx configuration
Date: Sun, 24 Dec 2023 07:53:26 +0000
Message-ID: <276260.c1868455787@nixpkgs.nixlore.dev>
In-Reply-To: <276260@nixpkgs.nixlore.dev>
References: <276260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276260#issuecomment-1868455787
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man in master branch acme test also fails:
```
vm-test-run-acme> webserver # [   10.397256] systemd[1]: Started Renew ACME Certificate for http.example.test.
vm-test-run-acme> webserver # the following new units were started: acme-http.example.test.timer
vm-test-run-acme> webserver # [   10.458161] nixos[850]: finished switching to system configuration /nix/store/qzr6lg01s2w67a5z50vq5bfmjwbsg5sf-nixos-system-webserver-24.05.git.5655d975b1e0
vm-test-run-acme> (finished: must succeed: /run/current-system/specialisation/http01lego/bin/switch-to-configuration test, in 3.10 seconds)
vm-test-run-acme> webserver: waiting for unit acme-finished-http.example.test.target
vm-test-run-acme> Test "Can request certificate with Lego's built in web server" failed with error: "unit "acme-finished-http.example.test.target" is inactive and there are no pending jobs"
vm-test-run-acme> cleanup
vm-test-run-acme> kill machine (pid 7)
vm-test-run-acme> acme # qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3.11)
vm-test-run-acme> kill machine (pid 28)
vm-test-run-acme> client # qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3.11)
vm-test-run-acme> kill machine (pid 49)
vm-test-run-acme> dnsserver # qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3.11)
vm-test-run-acme> kill machine (pid 70)
vm-test-run-acme> webserver # qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3.11)
vm-test-run-acme> (finished: cleanup, in 0.35 seconds)
vm-test-run-acme> kill vlan (pid 5)
```
