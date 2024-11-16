From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Immich login fails after update
Date: Sat, 16 Nov 2024 13:24:32 +0000
Message-ID: <356463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356463
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When logging into the web interface, the API call to `/api/server/about` fails with a 500. Other similar API calls are successful.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Have immich before 1.120 installed
2. Run nixos-rebuild switch on 2024-11-16
3. Try to log in

## Expected behavior

Logging in works.

## Additional context

See [this discord thread](https://discord.com/channels/979116623879368755/1307328941446529035) for stuff that I tried to exclude caching issues.

The response to the mentioned API call that firefox logs is the following: `{"message":"Failed to get about info","error":"Internal Server Error","statusCode":500,"correlationId":"REDACTED"}`

Immich log:
```
Nov 16 14:32:54 hetzner systemd[1]: Started Immich backend server (Self-hosted photo and video backup solution).
░░ Subject: A start job for unit immich-server.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit immich-server.service has finished successfully.
░░ 
░░ The job identifier is 184.
Nov 16 14:34:51 hetzner immich[1107]: Starting api worker
Nov 16 14:34:51 hetzner immich[1107]: Starting microservices worker
Nov 16 14:34:56 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:56 PM     LOG [Microservices:EventRepository] Initialized websocket server
Nov 16 14:34:57 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:57 PM     LOG [Api:EventRepository] Initialized websocket server
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:MetadataService] Bootstrapping metadata service
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:MetadataService] Initializing metadata service
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:MapRepository] Initializing metadata repository
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:MetadataService] Initialized local reverse geocoder
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:ServerService] Feature Flags: {
Nov 16 14:34:58 hetzner immich[2511]:   "smartSearch": true,
Nov 16 14:34:58 hetzner immich[2511]:   "facialRecognition": true,
Nov 16 14:34:58 hetzner immich[2511]:   "duplicateDetection": true,
Nov 16 14:34:58 hetzner immich[2511]:   "map": true,
Nov 16 14:34:58 hetzner immich[2511]:   "reverseGeocoding": true,
Nov 16 14:34:58 hetzner immich[2511]:   "importFaces": false,
Nov 16 14:34:58 hetzner immich[2511]:   "sidecar": true,
Nov 16 14:34:58 hetzner immich[2511]:   "search": true,
Nov 16 14:34:58 hetzner immich[2511]:   "trash": true,
Nov 16 14:34:58 hetzner immich[2511]:   "oauth": false,
Nov 16 14:34:58 hetzner immich[2511]:   "oauthAutoLaunch": false,
Nov 16 14:34:58 hetzner immich[2511]:   "passwordLogin": true,
Nov 16 14:34:58 hetzner immich[2511]:   "configFile": false,
Nov 16 14:34:58 hetzner immich[2511]:   "email": false
Nov 16 14:34:58 hetzner immich[2511]: }
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:ServerService] Feature Flags: {
Nov 16 14:34:58 hetzner immich[1107]:   "smartSearch": true,
Nov 16 14:34:58 hetzner immich[1107]:   "facialRecognition": true,
Nov 16 14:34:58 hetzner immich[1107]:   "duplicateDetection": true,
Nov 16 14:34:58 hetzner immich[1107]:   "map": true,
Nov 16 14:34:58 hetzner immich[1107]:   "reverseGeocoding": true,
Nov 16 14:34:58 hetzner immich[1107]:   "importFaces": false,
Nov 16 14:34:58 hetzner immich[1107]:   "sidecar": true,
Nov 16 14:34:58 hetzner immich[1107]:   "search": true,
Nov 16 14:34:58 hetzner immich[1107]:   "trash": true,
Nov 16 14:34:58 hetzner immich[1107]:   "oauth": false,
Nov 16 14:34:58 hetzner immich[1107]:   "oauthAutoLaunch": false,
Nov 16 14:34:58 hetzner immich[1107]:   "passwordLogin": true,
Nov 16 14:34:58 hetzner immich[1107]:   "configFile": false,
Nov 16 14:34:58 hetzner immich[1107]:   "email": false
Nov 16 14:34:58 hetzner immich[1107]: }
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:StorageService] Verifying system mount folder checks, current state: {"mountFiles":true,"mountChecks":{"thumbs":true,"upload":true,"backups":true,"library":true,"profile":true,"encoded-video":true}}
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:StorageService] Successfully verified system mount folder checks
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:StorageService] Verifying system mount folder checks, current state: {"mountFiles":true,"mountChecks":{"thumbs":true,"upload":true,"backups":true,"library":true,"profile":true,"encoded-video":true}}
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:StorageService] Successfully verified system mount folder checks
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:SystemConfigService] LogLevel=log (set via system config)
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:NestFactory] Starting Nest application...
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] BullModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] OpenTelemetryModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] TypeOrmModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] OpenTelemetryCoreModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] DiscoveryModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] ClsModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] ScheduleModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] BullModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] BullModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] TypeOrmCoreModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] TypeOrmModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:InstanceLoader] ApiModule dependencies initialized
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] APIKeyController {/api/api-keys}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/api-keys, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/api-keys, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/api-keys/:id, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/api-keys/:id, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/api-keys/:id, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] ActivityController {/api/activities}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/activities, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/activities, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/activities/statistics, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/activities/:id, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] AlbumController {/api/albums}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/albums, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/albums, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/albums/statistics, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/albums/:id, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/albums/:id, PATCH} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/albums/:id, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/albums/:id/assets, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/albums/:id/assets, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/albums/:id/users, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/albums/:id/user/:userId, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/albums/:id/user/:userId, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] AppController {/api}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/.well-known/immich, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/custom.css, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] AssetController {/api/assets}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/memory-lane, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/random, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/device/:deviceId, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/statistics, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/jobs, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/:id, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/:id, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] AssetMediaController {/api/assets}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/:id/original, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/:id/original, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/:id/thumbnail, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/:id/video/playback, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/exist, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/assets/bulk-upload-check, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] AuditController {/api/audit}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/audit/deletes, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] AuthController {/api/auth}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/auth/login, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/auth/admin-sign-up, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/auth/validateToken, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/auth/change-password, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/auth/logout, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] DownloadController {/api/download}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/download/info, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/download/archive, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] DuplicateController {/api/duplicates}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/duplicates, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] FaceController {/api/faces}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/faces, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/faces/:id, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] JobController {/api/jobs}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/jobs, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/jobs, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/jobs/:id, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] LibraryController {/api/libraries}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/libraries, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/libraries, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/libraries/:id, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/libraries/:id, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/libraries/:id, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/libraries/:id/validate, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/libraries/:id/statistics, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/libraries/:id/scan, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] MapController {/api/map}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/map/markers, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/map/reverse-geocode, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] MemoryController {/api/memories}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/memories, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/memories, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/memories/:id, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/memories/:id, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/memories/:id, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/memories/:id/assets, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/memories/:id/assets, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] NotificationController {/api/notifications}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/notifications/test-email, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] OAuthController {/api/oauth}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/oauth/mobile-redirect, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/oauth/authorize, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/oauth/callback, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/oauth/link, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/oauth/unlink, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] PartnerController {/api/partners}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/partners, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/partners/:id, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/partners/:id, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/partners/:id, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] PersonController {/api/people}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/people, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/people, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/people, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/people/:id, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/people/:id, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/people/:id/statistics, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/people/:id/thumbnail, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/people/:id/reassign, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/people/:id/merge, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] ReportController {/api/reports}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/reports, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/reports/checksum, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/reports/fix, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] SearchController {/api/search}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/search/metadata, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/search/random, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/search/smart, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/search/explore, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/search/person, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/search/places, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/search/cities, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/search/suggestions, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] ServerController {/api/server}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/about, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/storage, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/ping, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/version, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/version-history, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/features, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/theme, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/config, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/statistics, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/media-types, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/license, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/license, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/server/license, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] SessionController {/api/sessions}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/sessions, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/sessions, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/sessions/:id, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] SharedLinkController {/api/shared-links}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/shared-links, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/shared-links/me, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/shared-links/:id, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/shared-links, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/shared-links/:id, PATCH} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/shared-links/:id, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/shared-links/:id/assets, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/shared-links/:id/assets, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] StackController {/api/stacks}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/stacks, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/stacks, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/stacks, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/stacks/:id, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/stacks/:id, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/stacks/:id, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] SyncController {/api/sync}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/sync/full-sync, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/sync/delta-sync, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] SystemConfigController {/api/system-config}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/system-config, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/system-config/defaults, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/system-config, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/system-config/storage-template-options, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] SystemMetadataController {/api/system-metadata}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/system-metadata/admin-onboarding, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/system-metadata/admin-onboarding, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/system-metadata/reverse-geocoding-state, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] TagController {/api/tags}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/tags, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/tags, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/tags, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/tags/assets, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/tags/:id, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/tags/:id, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/tags/:id, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/tags/:id/assets, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/tags/:id/assets, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] TimelineController {/api/timeline}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/timeline/buckets, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/timeline/bucket, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] TrashController {/api/trash}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/trash/empty, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/trash/restore, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/trash/restore/assets, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] UserAdminController {/api/admin/users}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/admin/users, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/admin/users, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/admin/users/:id, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/admin/users/:id, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/admin/users/:id, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/admin/users/:id/preferences, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/admin/users/:id/preferences, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/admin/users/:id/restore, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] UserController {/api/users}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users/me, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users/me, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users/me/preferences, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users/me/preferences, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users/me/license, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users/me/license, PUT} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users/me/license, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users/:id, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users/profile-image, POST} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users/profile-image, DELETE} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/users/:id/profile-image, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RoutesResolver] ViewController {/api/view}:
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/view/folder/unique-paths, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:RouterExplorer] Mapped {/api/view/folder, GET} route
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:NestApplication] Nest application successfully started
Nov 16 14:34:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:34:58 PM     LOG [Api:Bootstrap] Immich Server is listening on http://[::1]:2283 [v1.120.1] [production] 
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:SystemConfigService] LogLevel=log (set via system config)
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:NestFactory] Starting Nest application...
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:InstanceLoader] BullModule dependencies initialized
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:InstanceLoader] OpenTelemetryModule dependencies initialized
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:InstanceLoader] TypeOrmModule dependencies initialized
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:InstanceLoader] OpenTelemetryCoreModule dependencies initialized
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:InstanceLoader] DiscoveryModule dependencies initialized
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:InstanceLoader] ClsModule dependencies initialized
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:InstanceLoader] BullModule dependencies initialized
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:InstanceLoader] BullModule dependencies initialized
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:InstanceLoader] TypeOrmCoreModule dependencies initialized
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:InstanceLoader] TypeOrmModule dependencies initialized
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:InstanceLoader] MicroservicesModule dependencies initialized
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:NestApplication] Nest application successfully started
Nov 16 14:34:58 hetzner immich[1107]: [Nest] 1107  - 11/16/2024, 2:34:58 PM     LOG [Microservices:Bootstrap] Immich Microservices is running [v1.120.1] [production] 
Nov 16 14:43:52 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:43:52 PM   ERROR [Api:Error: BatchCluster has ended, cannot enqueue -ver
Nov 16 14:43:52 hetzner immich[2511]: -ignoreMinorErrors
Nov 16 14:43:52 hetzner immich[2511]: -execute
Nov 16 14:43:52 hetzner immich[2511]:     at BatchCluster.enqueueTask (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/batch-cluster/dist/BatchCluster.js:186:25)
Nov 16 14:43:52 hetzner immich[2511]:     at f (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/exiftool-vendored/dist/ExifTool.js:402:38)
Nov 16 14:43:52 hetzner immich[2511]:     at async g (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/exiftool-vendored/dist/AsyncRetry.js:8:20)~6hrlb1xv] Unknown error: Error: BatchCluster has ended, cannot enqueue -ver
Nov 16 14:43:52 hetzner immich[2511]: -ignoreMinorErrors
Nov 16 14:43:52 hetzner immich[2511]: -execute
Nov 16 14:43:52 hetzner immich[2511]: 
Nov 16 14:45:39 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:45:39 PM     LOG [Api:EventRepository] Websocket Connect:    VtOdoNpvj8ESbo4ZAAAB
Nov 16 14:45:40 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:45:40 PM     LOG [Api:EventRepository] Websocket Disconnect: VtOdoNpvj8ESbo4ZAAAB
Nov 16 14:45:48 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:45:48 PM   ERROR [Api:Error: BatchCluster has ended, cannot enqueue -ver
Nov 16 14:45:48 hetzner immich[2511]: -ignoreMinorErrors
Nov 16 14:45:48 hetzner immich[2511]: -execute
Nov 16 14:45:48 hetzner immich[2511]:     at BatchCluster.enqueueTask (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/batch-cluster/dist/BatchCluster.js:186:25)
Nov 16 14:45:48 hetzner immich[2511]:     at f (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/exiftool-vendored/dist/ExifTool.js:402:38)
Nov 16 14:45:48 hetzner immich[2511]:     at async g (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/exiftool-vendored/dist/AsyncRetry.js:8:20)~k6tua7pq] Unknown error: Error: BatchCluster has ended, cannot enqueue -ver
Nov 16 14:45:48 hetzner immich[2511]: -ignoreMinorErrors
Nov 16 14:45:48 hetzner immich[2511]: -execute
Nov 16 14:45:48 hetzner immich[2511]: 
Nov 16 14:45:59 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:45:59 PM   ERROR [Api:Error: BatchCluster has ended, cannot enqueue -ver
Nov 16 14:45:59 hetzner immich[2511]: -ignoreMinorErrors
Nov 16 14:45:59 hetzner immich[2511]: -execute
Nov 16 14:45:59 hetzner immich[2511]:     at BatchCluster.enqueueTask (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/batch-cluster/dist/BatchCluster.js:186:25)
Nov 16 14:45:59 hetzner immich[2511]:     at f (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/exiftool-vendored/dist/ExifTool.js:402:38)
Nov 16 14:45:59 hetzner immich[2511]:     at async g (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/exiftool-vendored/dist/AsyncRetry.js:8:20)~h6sjxfyg] Unknown error: Error: BatchCluster has ended, cannot enqueue -ver
Nov 16 14:45:59 hetzner immich[2511]: -ignoreMinorErrors
Nov 16 14:45:59 hetzner immich[2511]: -execute
Nov 16 14:45:59 hetzner immich[2511]: 
Nov 16 14:48:06 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:48:06 PM   ERROR [Api:Error: BatchCluster has ended, cannot enqueue -ver
Nov 16 14:48:06 hetzner immich[2511]: -ignoreMinorErrors
Nov 16 14:48:06 hetzner immich[2511]: -execute
Nov 16 14:48:06 hetzner immich[2511]:     at BatchCluster.enqueueTask (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/batch-cluster/dist/BatchCluster.js:186:25)
Nov 16 14:48:06 hetzner immich[2511]:     at f (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/exiftool-vendored/dist/ExifTool.js:402:38)
Nov 16 14:48:06 hetzner immich[2511]:     at async g (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/exiftool-vendored/dist/AsyncRetry.js:8:20)~e4q1ogtf] Unknown error: Error: BatchCluster has ended, cannot enqueue -ver
Nov 16 14:48:06 hetzner immich[2511]: -ignoreMinorErrors
Nov 16 14:48:06 hetzner immich[2511]: -execute
Nov 16 14:48:06 hetzner immich[2511]: 
Nov 16 14:59:53 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 2:59:53 PM   ERROR [Api:Error: BatchCluster has ended, cannot enqueue -ver
Nov 16 14:59:53 hetzner immich[2511]: -ignoreMinorErrors
Nov 16 14:59:53 hetzner immich[2511]: -execute
Nov 16 14:59:53 hetzner immich[2511]:     at BatchCluster.enqueueTask (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/batch-cluster/dist/BatchCluster.js:186:25)
Nov 16 14:59:53 hetzner immich[2511]:     at f (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/exiftool-vendored/dist/ExifTool.js:402:38)
Nov 16 14:59:53 hetzner immich[2511]:     at async g (/nix/store/s68j9ryvlcfayh8wc6s8mbqwbhhsb742-immich-1.120.1/node_modules/exiftool-vendored/dist/AsyncRetry.js:8:20)~g5si2ydq] Unknown error: Error: BatchCluster has ended, cannot enqueue -ver
Nov 16 14:59:53 hetzner immich[2511]: -ignoreMinorErrors
Nov 16 14:59:53 hetzner immich[2511]: -execute
Nov 16 14:59:53 hetzner immich[2511]: 
Nov 16 15:04:58 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 3:04:58 PM     LOG [Api:EventRepository] Websocket Connect:    y1RNd0sVlYJXoy1LAAAD
Nov 16 15:05:38 hetzner immich[2511]: [Nest] 2511  - 11/16/2024, 3:05:38 PM     LOG [Api:EventRepository] Websocket Disconnect: y1RNd0sVlYJXoy1LAAAD
```

## Metadata

```
~ 15.6s ❱ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11pre706477.dc460ec76cbf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Notify maintainers

@jvanbruegge @Scrumplex @Titaniumtown

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356463
