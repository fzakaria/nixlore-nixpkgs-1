From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Fri, 26 Jul 2024 18:16:37 +0000
Message-ID: <324127.r2202412857@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#pullrequestreview-2202412857
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I didn't dive very far into the code but I've been testing this intensively over the last few days and it looks very good.

One difference from the Docker setup is that thumbnails for at least some types raw files don't get generated, or fall back to the included thumbnail (which is ok for small thumbnails, but not for big ones). For the latter case logs says everything is fine, for the former I have this:

```
[Nest] 3439377  - 07/26/2024, 7:41:08 PM   ERROR [Microservices:JobService] Unable to run job handler (thumbnailGeneration/generate-preview): Error: vips_colourspace: no known route from 'multiband' to 'rgb16'
[Nest] 3439377  - 07/26/2024, 7:41:08 PM   ERROR [Microservices:JobService] Error: vips_colourspace: no known route from 'multiband' to 'rgb16'
    at Sharp.toFile (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/node_modules/sharp/lib/output.js:89:19)
    at MediaRepository.generateThumbnail (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/dist/repositories/media.repository.js:69:14)
    at MediaService.generateThumbnail (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/dist/services/media.service.js:164:48)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
    at async MediaService.handleGeneratePreview (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/dist/services/media.service.js:135:29)
    at async /nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/dist/services/job.service.js:148:36
    at async Worker.processJob (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/node_modules/bullmq/dist/cjs/classes/worker.js:394:28)
    at async Worker.retryIfFailed (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/node_modules/bullmq/dist/cjs/classes/worker.js:581:24)
[Nest] 3439377  - 07/26/2024, 7:41:08 PM   ERROR [Microservices:JobService] Object:
{
  "id": "b018f8f5-ab94-4949-9d25-ed2748d2f239"
}
```
I haven't been able to pinpoint where the issue comes from... [Here](https://cloud.frogeye.fr/s/MJBD5tFmt8JCy77) are some samples that work on a Docker setup if you want to test for yourself.

(Also, 1.110 is out now but I expect they'll release versions faster than we can test this MR :D)
