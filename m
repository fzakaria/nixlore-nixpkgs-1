From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Some cuda libraries do not work without extra LD_LIBRARY_PATH
Date: Wed, 18 Dec 2024 23:24:17 +0000
Message-ID: <366109.c2552454330@nixpkgs.nixlore.dev>
In-Reply-To: <366109@nixpkgs.nixlore.dev>
References: <366109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366109#issuecomment-2552454330
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I should have specified that I did use (I think!) CDI. I'm a bit feeling in the dark here, not being that familiar with Docker. But this is what I have in my `docker-compose.yml`:
```yaml
  celery-gpu: &celery-gpu
    <<: *app
    environment:
      - KRAKEN_TRAINING_DEVICE=cuda:0
      - NVIDIA_VISIBLE_DEVICES=all
      - NVIDIA_DRIVER_CAPABILITIES=all
      - LD_LIBRARY_PATH=/usr/local/nvidia/lib64
    command: "celery -A escriptorium worker -l INFO -E -Ofair --prefetch-multiplier 1 -Q gpu -c 1 --max-tasks-per-child=1"
    shm_size: '3gb'
    deploy:
      resources:
        reservations:
          devices:
            - driver: cdi
              device_ids:
                - nvidia.com/gpu=all
              capabilities: [gpu]
```
The shell log above and the error about not being able to open `libcuda.so` is from this container; without that LD_LIBRARY_PATH, it fails to open `libcuda.so`.

By the way, is this CDI approach NixOS independent? I.e. is the above docker-compose definition something one might reasonably try to upstream?
