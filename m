From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Some cuda libraries do not work without extra LD_LIBRARY_PATH
Date: Thu, 19 Dec 2024 07:27:23 +0000
Message-ID: <366109.c2552963539@nixpkgs.nixlore.dev>
In-Reply-To: <366109@nixpkgs.nixlore.dev>
References: <366109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366109#issuecomment-2552963539
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apologies, I should have specified that I did use (I think!) CDI

Can you share your NixOS configuration? If you have `/var/run/cdi/nvidia-container-toolkit.json` in your system and it contains a valid JSON, it means the CDI specs are being generated correctly.

If you have [virtualisation.docker.enableNvidia](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=enableNvidia) enabled in your configuration, disable it, so that you get rid of the runtime wrappers. You can also clean up your docker compose removing the environment variables that apply to them:
```yaml
  celery-gpu: &celery-gpu
    <<: *app
    environment:
      - KRAKEN_TRAINING_DEVICE=cuda:0
    command: "celery -A escriptorium worker -l INFO -E -Ofair --prefetch-multiplier 1 -Q gpu -c 1 --max-tasks-per-child=1"
    shm_size: '3gb'
    deploy:
      resources:
        reservations:
          devices:
            - driver: cdi
              device_ids:
                - nvidia.com/gpu=all
```
> By the way, is this CDI approach NixOS independent? I.e. is the above docker-compose definition something one might reasonably try to upstream?

CDI is a spec being pushed by some vendors and some like Nvidia implement it, it's certainly NixOS independent. However, we need to tweak some things here and there because of how NixOS works.

I'd say it would be fine to try to upstream it, specifically the device IDs in your case is a very common one generated always by the Nvidia tooling `nvidia.com/gpu=all`, so that should not be a problem in that sense from my POV, but up to the project documentation team.
