From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Documentation:_podman_=E5=AE=B9=E5=99=A8=E5=BC=80=E6=9C=BA?= =?utf-8?q?=E8=87=AA=E5=90=AF=E5=8A=A8_Podman_container_booting_and_self-b?= =?utf-8?q?ooting?=
Date: Sun, 15 Sep 2024 07:57:51 +0000
Message-ID: <341589.c2351445448@nixpkgs.nixlore.dev>
In-Reply-To: <341589@nixpkgs.nixlore.dev>
References: <341589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341589#issuecomment-2351445448
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For information
https://discourse.nixos.org/t/running-a-docker-compose-file-automatically/24663/2
``` nix
systemd.services.my-docker-compose = {
    script = ''
      docker-compose -f ${./path-to/docker-compose.yml}
    '';
    wantedBy = ["multi-user.target"];
    # If you use podman
    after = ["podman.service" "podman.socket"];
    # If you use docker
    # after = ["docker.service" "docker.socket"];
};
```
https://github.com/aksiksi/compose2nix
Looking for other solutions
