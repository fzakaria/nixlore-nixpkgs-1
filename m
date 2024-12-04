From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] folly: skip overlay precise timing tests
Date: Wed, 04 Dec 2024 21:21:23 +0000
Message-ID: <361878.patch.0a18d86b9a22@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878/commits/0a18d86b9a2286fef502e1304bf34ccc58aaa425
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 3d84de4ea5c7..f7fa09d254db 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -147,6 +147,19 @@ stdenv.mkDerivation (finalAttrs: {
             "io_async_ssl_session_test.SSLSessionTest.BasicTest"
             "io_async_ssl_session_test.SSLSessionTest.NullSessionResumptionTest"
             "singleton_thread_local_test.SingletonThreadLocalDeathTest.Overload"
+
+            # very strict timing constraints, will fail under load
+            "io_async_hh_wheel_timer_test.HHWheelTimerTest.CancelTimeout"
+            "io_async_hh_wheel_timer_test.HHWheelTimerTest.DefaultTimeout"
+            "io_async_hh_wheel_timer_test.HHWheelTimerTest.DeleteWheelInTimeout"
+            "io_async_hh_wheel_timer_test.HHWheelTimerTest.DestroyTimeoutSet"
+            "io_async_hh_wheel_timer_test.HHWheelTimerTest.FireOnce"
+            "io_async_hh_wheel_timer_test.HHWheelTimerTest.GetTimeRemaining"
+            "io_async_hh_wheel_timer_test.HHWheelTimerTest.IntrusivePtr"
+            "io_async_hh_wheel_timer_test.HHWheelTimerTest.Level1"
+            "io_async_hh_wheel_timer_test.HHWheelTimerTest.NegativeTimeout"
+            "io_async_hh_wheel_timer_test.HHWheelTimerTest.ReschedTest"
+            "io_async_hh_wheel_timer_test.HHWheelTimerTest.SlowFast"
           ]
           ++ lib.optionals stdenv.hostPlatform.isLinux [
             "concurrency_cache_locality_test.CacheLocality.BenchmarkSysfs"
