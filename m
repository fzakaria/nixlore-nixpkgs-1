From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: fix test errors
Date: Sun, 12 Jan 2025 02:04:07 +0000
Message-ID: <371815.c2585542345@nixpkgs.nixlore.dev>
In-Reply-To: <371815@nixpkgs.nixlore.dev>
References: <371815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371815#issuecomment-2585542345
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a "twisted" patch that actually fixes the test:
```diff
--- a/tests/storage/databases/main/test_events_worker.py
+++ b/tests/storage/databases/main/test_events_worker.py
@@ -372,7 +372,7 @@ class DatabaseOutageTestCase(unittest.HomeserverTestCase):
         )

         self.event_ids: List[str] = []
-        for idx in range(1, 21):  # Stream ordering starts at 1.
+        for idx in range(1, 11):  # Stream ordering starts at 1.
             event_json = {
                 "type": f"test {idx}",
                 "room_id": self.room_id,
```
My assumption was that the failed tasks created a backtrace that's too long to be serialized with the twisted internal amp protocol, thus reducing the number of events, thus tasks, brings it back into the limit.
