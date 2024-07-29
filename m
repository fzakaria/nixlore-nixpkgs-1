From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 29 Jul 2024 12:36:28 +0000
Message-ID: <324127.c2255817556@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2255817556
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing this module today, and discovered that generating thumbnails failed for heic files from my phone.

  Log
```
Jul 29 19:33:34 weilite server[795]: [Nest] 795  - 07/29/2024, 7:33:34 PM   ERROR [Microservices:JobService] Unable to run job handler (thumbnailGeneration/generate-preview): Error: /mnt/XinPhotos/immich/library/admin/2024/2024-05-14/20240514_161132.heic: bad seek to 7948144
Jul 29 19:33:34 weilite server[795]: heif: Unsupported feature: Unsupported codec (4.3000)
Jul 29 19:33:34 weilite server[795]: [Nest] 795  - 07/29/2024, 7:33:34 PM   ERROR [Microservices:JobService] Error: /mnt/XinPhotos/immich/library/admin/2024/2024-05-14/20240514_161132.heic: bad seek to 7948144
Jul 29 19:33:34 weilite server[795]: heif: Unsupported feature: Unsupported codec (4.3000)
Jul 29 19:33:34 weilite server[795]:     at Sharp.toFile (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/node_modules/sharp/lib/output.js:89:19)
Jul 29 19:33:34 weilite server[795]:     at MediaRepository.generateThumbnail (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/dist/repositories/media.repository.js:69:14)
Jul 29 19:33:34 weilite server[795]:     at MediaService.generateThumbnail (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/dist/services/media.service.js:164:48)
Jul 29 19:33:34 weilite server[795]:     at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
Jul 29 19:33:34 weilite server[795]:     at async MediaService.handleGeneratePreview (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/dist/services/media.service.js:135:29)
Jul 29 19:33:34 weilite server[795]:     at async /nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/dist/services/job.service.js:148:36
Jul 29 19:33:34 weilite server[795]:     at async Worker.processJob (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/node_modules/bullmq/dist/cjs/classes/worker.js:394:28)
Jul 29 19:33:34 weilite server[795]:     at async Worker.retryIfFailed (/nix/store/hjw0dx1ap99l7dqi06k1a5f2dmgl0akq-immich-1.109.2/node_modules/bullmq/dist/cjs/classes/worker.js:581:24)
Jul 29 19:33:34 weilite server[795]: [Nest] 795  - 07/29/2024, 7:33:34 PM   ERROR [Microservices:JobService] Object:
Jul 29 19:33:34 weilite server[795]: {
Jul 29 19:33:34 weilite server[795]:   "id": "db366035-dce6-4d12-8127-67ca60a12fb3"
Jul 29 19:33:34 weilite server[795]: }
```
This might be related to [lovell/sharp#2518](https://github.com/lovell/sharp/issues/2518), so I agree with @GeoffreyFrogeye that it seems like vips provided in buildInputs is not used in the final result.
