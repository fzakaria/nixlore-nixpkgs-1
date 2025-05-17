From: "CUexter" <CUexter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit's cdi not completing before docker.service leading to failing containers which require nvidia gpu on boot
Date: Sat, 17 May 2025 03:46:53 +0000
Message-ID: <353059.c2888032980@nixpkgs.nixlore.dev>
In-Reply-To: <353059@nixpkgs.nixlore.dev>
References: <353059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353059#issuecomment-2888032980
X-GitHub-Login: CUexter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# docker-compose.yml
version: "3.9"

services:
  nvidia-smi:
    image: ubuntu:latest
    command: ["nvidia-smi", "-L"]  
    deploy:
      resources:
        reservations:
          devices:
            - driver: nvidia     
              count: all    
              capabilities: [gpu] 

```
```
docker compose up
Error response from daemon: could not select device driver "nvidia" with capabilities: [[gpu]]
```
i am using your nixpkgs 
```
    nixpkgs.url = "github:ereslibre/nixpkgs/fix-nvidia-container-wrapper";
```
