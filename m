From: "gitwah" <gitwah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 14 Jul 2024 10:11:24 +0000
Message-ID: <324127.c2227291110@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2227291110
X-GitHub-Login: gitwah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an issue with HEIC / HEIF images, they can't be viewed and theres no thumbnail generated. Might be related to the implementation of libheif?

Error log of immich-server:
```
Jul 14 11:24:59 server2 server[174045]: [Nest] 174045  - 07/14/2024, 11:24:59 AM   ERROR [Microservices:JobService] Unable to run job handler (thumbnailGeneration/generate-preview): Error: /var/lib/immich/upload/8046b9e9-b0cf-46d1-9bc7-542fca747436/81/a3/81a3dc3a-db01-45ea-abe5-ed6996ced369.HEIC: bad seek to 1531357
Jul 14 11:24:59 server2 server[174045]: heif: Unsupported feature: Unsupported codec (4.3000)
Jul 14 11:24:59 server2 server[174045]: [Nest] 174045  - 07/14/2024, 11:24:59 AM   ERROR [Microservices:JobService] Error: /var/lib/immich/upload/8046b9e9-b0cf-46d1-9bc7-542fca747436/81/a3/81a3dc3a-db01-45ea-abe5-ed6996ced369.HEIC: bad seek to 1531357
Jul 14 11:24:59 server2 server[174045]: heif: Unsupported feature: Unsupported codec (4.3000)
Jul 14 11:24:59 server2 server[174045]:     at Sharp.toFile (/nix/store/k6sa9kikymqmbnpfbkvnamk1ci793d2p-immich-1.107.1/node_modules/sharp/lib/output.js:89:19)
Jul 14 11:24:59 server2 server[174045]:     at MediaRepository.generateThumbnail (/nix/store/k6sa9kikymqmbnpfbkvnamk1ci793d2p-immich-1.107.1/dist/repositories/media.repository.js:69:14)
Jul 14 11:24:59 server2 server[174045]:     at MediaService.generateThumbnail (/nix/store/k6sa9kikymqmbnpfbkvnamk1ci793d2p-immich-1.107.1/dist/services/media.service.js:158:48)
Jul 14 11:24:59 server2 server[174045]:     at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
Jul 14 11:24:59 server2 server[174045]:     at async MediaService.handleGeneratePreview (/nix/store/k6sa9kikymqmbnpfbkvnamk1ci793d2p-immich-1.107.1/dist/services/media.service.js:135:29)
Jul 14 11:24:59 server2 server[174045]:     at async /nix/store/k6sa9kikymqmbnpfbkvnamk1ci793d2p-immich-1.107.1/dist/services/job.service.js:148:36
Jul 14 11:24:59 server2 server[174045]:     at async Worker.processJob (/nix/store/k6sa9kikymqmbnpfbkvnamk1ci793d2p-immich-1.107.1/node_modules/bullmq/dist/cjs/classes/worker.js:394:28)
Jul 14 11:24:59 server2 server[174045]:     at async Worker.retryIfFailed (/nix/store/k6sa9kikymqmbnpfbkvnamk1ci793d2p-immich-1.107.1/node_modules/bullmq/dist/cjs/classes/worker.js:581:24)
Jul 14 11:24:59 server2 server[174045]: [Nest] 174045  - 07/14/2024, 11:24:59 AM   ERROR [Microservices:JobService] Object:
Jul 14 11:24:59 server2 server[174045]: {
Jul 14 11:24:59 server2 server[174045]:   "id": "dd9353ed-3d2d-4099-b6cc-a5e8d5382519",
Jul 14 11:24:59 server2 server[174045]:   "source": "upload"
Jul 14 11:24:59 server2 server[174045]: }
```
