From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Mon, 09 Sep 2024 06:23:38 +0000
Message-ID: <322400.c2337226318@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2337226318
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add to https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2336724982, you can choose specific devices to be exposed by their ID. Had you say, 5 GPU's, if you wanted to expose 0, 2 and 4 only you can do:

```yaml
    deploy:
      resources:
        reservations:
          devices:
           - driver: cdi
             device_ids:
                - nvidia.com/gpu=0
                - nvidia.com/gpu=2
                - nvidia.com/gpu=4
```
