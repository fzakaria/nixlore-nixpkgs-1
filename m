From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Tue, 09 Jan 2024 04:57:26 +0000
Message-ID: <279737.patch.6a99e953890f@nixpkgs.nixlore.dev>
In-Reply-To: <279737@nixpkgs.nixlore.dev>
References: <279737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279737/commits/6a99e953890f75c43f6ce03cb1903a72cb23df05
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tensorflow/absl_py_argparse_flags.patch   |  11 -
 .../tensorflow/absl_to_std.patch              | 389 ------------------
 .../tensorflow/com_google_absl_add_log.patch  |   3 +-
 .../tensorflow/compute-links.patch            |  14 +
 .../tensorflow/compute-relative.sh            |  12 +
 .../core-rules-python-use-nix.patch           |  13 +
 .../python-modules/tensorflow/default.nix     |  64 +--
 .../tensorflow/fix-syslib-references.patch    |  12 +
 .../tensorflow/pybind11-osx.patch             |  12 +
 .../tensorflow/remove-keras-dependency.patch  |  13 +
 .../tensorflow/rules-python-use-nix.patch     |  75 ++++
 pkgs/top-level/python-packages.nix            |  20 +
 12 files changed, 211 insertions(+), 427 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tensorflow/absl_py_argparse_flags.patch
 delete mode 100644 pkgs/development/python-modules/tensorflow/absl_to_std.patch
 create mode 100644 pkgs/development/python-modules/tensorflow/compute-links.patch
 create mode 100644 pkgs/development/python-modules/tensorflow/compute-relative.sh
 create mode 100644 pkgs/development/python-modules/tensorflow/core-rules-python-use-nix.patch
 create mode 100644 pkgs/development/python-modules/tensorflow/fix-syslib-references.patch
 create mode 100644 pkgs/development/python-modules/tensorflow/pybind11-osx.patch
 create mode 100644 pkgs/development/python-modules/tensorflow/remove-keras-dependency.patch
 create mode 100644 pkgs/development/python-modules/tensorflow/rules-python-use-nix.patch

diff --git a/pkgs/development/python-modules/tensorflow/absl_py_argparse_flags.patch b/pkgs/development/python-modules/tensorflow/absl_py_argparse_flags.patch
deleted file mode 100644
index 1b130e22662e..000000000000
--- a/pkgs/development/python-modules/tensorflow/absl_py_argparse_flags.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff -Naurd x/third_party/systemlibs/absl_py.absl.flags.BUILD y/third_party/systemlibs/absl_py.absl.flags.BUILD
---- x/third_party/systemlibs/absl_py.absl.flags.BUILD	2023-09-20 06:02:15.079683729 +0000
-+++ y/third_party/systemlibs/absl_py.absl.flags.BUILD	2023-09-20 06:04:58.491897303 +0000
-@@ -5,3 +5,7 @@
- py_library(
-     name = "flags",
- )
-+
-+py_library(
-+    name = "argparse_flags",
-+)
diff --git a/pkgs/development/python-modules/tensorflow/absl_to_std.patch b/pkgs/development/python-modules/tensorflow/absl_to_std.patch
deleted file mode 100644
index b834ec983c94..000000000000
--- a/pkgs/development/python-modules/tensorflow/absl_to_std.patch
+++ /dev/null
@@ -1,389 +0,0 @@
-diff -Naurd x/tensorflow/c/experimental/stream_executor/stream_executor.cc y/tensorflow/c/experimental/stream_executor/stream_executor.cc
---- x/tensorflow/c/experimental/stream_executor/stream_executor.cc	2023-10-19 14:25:48.648646416 +0000
-+++ y/tensorflow/c/experimental/stream_executor/stream_executor.cc	2023-10-19 14:29:11.700743574 +0000
-@@ -23,6 +23,7 @@
- 
- #include <string>
- #include <utility>
-+#include <optional>
- 
- #include "absl/functional/any_invocable.h"
- #include "tensorflow/c/c_api_macros.h"
-@@ -275,17 +276,17 @@
-     stream_executor_->unified_memory_deallocate(&device_, mem);
-   }
- 
--  absl::optional<AllocatorStats> GetAllocatorStats() override {
-+  std::optional<AllocatorStats> GetAllocatorStats() override {
-     SP_AllocatorStats c_stats{SP_ALLOCATORSTATS_STRUCT_SIZE};
-     TF_Bool has_stats =
-         stream_executor_->get_allocator_stats(&device_, &c_stats);
-     if (!has_stats) {
--      return absl::nullopt;
-+      return std::nullopt;
-     }
-     tsl::Status status = ValidateSPAllocatorStats(c_stats);
-     if (!status.ok()) {
-       LOG(ERROR) << status.message();
--      return absl::nullopt;
-+      return std::nullopt;
-     }
-     ::stream_executor::AllocatorStats stats;
-     stats.num_allocs = c_stats.num_allocs;
-diff -Naurd x/tensorflow/c/experimental/stream_executor/stream_executor_test.cc y/tensorflow/c/experimental/stream_executor/stream_executor_test.cc
---- x/tensorflow/c/experimental/stream_executor/stream_executor_test.cc	2023-10-19 14:25:48.648646416 +0000
-+++ y/tensorflow/c/experimental/stream_executor/stream_executor_test.cc	2023-10-19 14:29:11.700743574 +0000
-@@ -15,6 +15,7 @@
- #include "tensorflow/c/experimental/stream_executor/stream_executor.h"
- 
- #include <utility>
-+#include <optional>
- 
- #include "tensorflow/c/experimental/stream_executor/stream_executor_internal.h"
- #include "tensorflow/c/experimental/stream_executor/stream_executor_test_util.h"
-@@ -239,7 +240,7 @@
-   };
- 
-   StreamExecutor* executor = GetExecutor(0);
--  absl::optional<AllocatorStats> optional_stats = executor->GetAllocatorStats();
-+  std::optional<AllocatorStats> optional_stats = executor->GetAllocatorStats();
-   ASSERT_TRUE(optional_stats.has_value());
-   AllocatorStats stats = optional_stats.value();
-   ASSERT_EQ(stats.bytes_in_use, 123);
-diff -Naurd x/tensorflow/compiler/xla/stream_executor/allocator_stats.h y/tensorflow/compiler/xla/stream_executor/allocator_stats.h
---- x/tensorflow/compiler/xla/stream_executor/allocator_stats.h	2023-10-19 14:25:55.064649379 +0000
-+++ y/tensorflow/compiler/xla/stream_executor/allocator_stats.h	2023-10-19 14:29:11.700743574 +0000
-@@ -17,6 +17,7 @@
- #define TENSORFLOW_COMPILER_XLA_STREAM_EXECUTOR_ALLOCATOR_STATS_H_
- 
- #include <string>
-+#include <optional>
- 
- #include "absl/types/optional.h"
- #include "tensorflow/compiler/xla/stream_executor/platform/port.h"
-diff -Naurd x/tensorflow/core/common_runtime/mkl_cpu_allocator.h y/tensorflow/core/common_runtime/mkl_cpu_allocator.h
---- x/tensorflow/core/common_runtime/mkl_cpu_allocator.h	2023-10-19 14:25:58.996651199 +0000
-+++ y/tensorflow/core/common_runtime/mkl_cpu_allocator.h	2023-10-19 14:29:11.700743574 +0000
-@@ -22,6 +22,7 @@
- #ifdef INTEL_MKL
- 
- #include <cstdlib>
-+#include <optional>
- 
- #include "tensorflow/core/common_runtime/bfc_allocator.h"
- #include "tensorflow/core/common_runtime/pool_allocator.h"
-@@ -80,7 +81,7 @@
-     port::AlignedFree(ptr);
-   }
- 
--  absl::optional<AllocatorStats> GetStats() override {
-+  std::optional<AllocatorStats> GetStats() override {
-     mutex_lock l(mutex_);
-     return stats_;
-   }
-@@ -242,7 +243,7 @@
-       large_size_allocator_->DeallocateRaw(ptr);
-     }
-   }
--  absl::optional<AllocatorStats> GetStats() override {
-+  std::optional<AllocatorStats> GetStats() override {
-     auto s_stats = small_size_allocator_->GetStats();
-     auto l_stats = large_size_allocator_->GetStats();
- 
-diff -Naurd x/tensorflow/core/common_runtime/pluggable_device/pluggable_device_simple_allocator.cc y/tensorflow/core/common_runtime/pluggable_device/pluggable_device_simple_allocator.cc
---- x/tensorflow/core/common_runtime/pluggable_device/pluggable_device_simple_allocator.cc	2023-10-19 14:25:59.236651310 +0000
-+++ y/tensorflow/core/common_runtime/pluggable_device/pluggable_device_simple_allocator.cc	2023-10-19 14:29:11.700743574 +0000
-@@ -32,7 +32,7 @@
-   return sub_allocator_->Free(ptr, 0);
- }
- 
--absl::optional<AllocatorStats> PluggableDeviceSimpleAllocator::GetStats() {
-+std::optional<AllocatorStats> PluggableDeviceSimpleAllocator::GetStats() {
-   AllocatorStats stats_;
-   stats_.num_allocs = 0;
-   stats_.peak_bytes_in_use = 0;
-diff -Naurd x/tensorflow/core/common_runtime/pluggable_device/pluggable_device_simple_allocator.h y/tensorflow/core/common_runtime/pluggable_device/pluggable_device_simple_allocator.h
---- x/tensorflow/core/common_runtime/pluggable_device/pluggable_device_simple_allocator.h	2023-10-19 14:25:59.236651310 +0000
-+++ y/tensorflow/core/common_runtime/pluggable_device/pluggable_device_simple_allocator.h	2023-10-19 14:29:11.700743574 +0000
-@@ -19,6 +19,7 @@
- #include <string>
- #include <unordered_map>
- #include <vector>
-+#include <optional>
- 
- #include "tensorflow/core/common_runtime/device/device_mem_allocator.h"
- #include "tensorflow/core/platform/thread_annotations.h"
-@@ -37,7 +38,7 @@
- 
-   bool TracksAllocationSizes() const override { return false; }
-   string Name() override { return "Simple allocator"; }
--  absl::optional<AllocatorStats> GetStats() override;
-+  std::optional<AllocatorStats> GetStats() override;
- 
-   AllocatorMemoryType GetMemoryType() const override {
-     return sub_allocator_->GetMemoryType();
-diff -Naurd x/tensorflow/core/common_runtime/process_state.h y/tensorflow/core/common_runtime/process_state.h
---- x/tensorflow/core/common_runtime/process_state.h	2023-10-19 14:25:59.076651236 +0000
-+++ y/tensorflow/core/common_runtime/process_state.h	2023-10-19 14:29:11.704743576 +0000
-@@ -20,6 +20,7 @@
- #include <map>
- #include <unordered_map>
- #include <vector>
-+#include <optional>
- 
- #include "tensorflow/core/framework/allocator.h"
- #include "tensorflow/core/framework/allocator_registry.h"
-@@ -144,7 +145,7 @@
-   size_t AllocatedSize(const void* p) const override {
-     return a_->AllocatedSize(p);
-   }
--  absl::optional<AllocatorStats> GetStats() override { return a_->GetStats(); }
-+  std::optional<AllocatorStats> GetStats() override { return a_->GetStats(); }
-   bool ClearStats() override { return a_->ClearStats(); }
- 
-   AllocatorMemoryType GetMemoryType() const override {
-diff -Naurd x/tensorflow/core/common_runtime/step_stats_collector.cc y/tensorflow/core/common_runtime/step_stats_collector.cc
---- x/tensorflow/core/common_runtime/step_stats_collector.cc	2023-10-19 14:25:59.112651253 +0000
-+++ y/tensorflow/core/common_runtime/step_stats_collector.cc	2023-10-19 14:29:11.704743576 +0000
-@@ -15,6 +15,7 @@
- #include "tensorflow/core/common_runtime/step_stats_collector.h"
- 
- #include <memory>
-+#include <optional>
- 
- #include "tensorflow/core/common_runtime/costmodel_manager.h"
- #include "tensorflow/core/framework/allocation_description.pb.h"
-@@ -175,7 +176,7 @@
-   memory->set_peak_bytes(std::get<1>(sizes));
-   memory->set_live_bytes(std::get<2>(sizes));
- 
--  absl::optional<AllocatorStats> stats = allocator->GetStats();
-+  std::optional<AllocatorStats> stats = allocator->GetStats();
-   if (stats) {
-     memory->set_allocator_bytes_in_use(stats->bytes_in_use);
-   }
-diff -Naurd x/tensorflow/core/framework/allocator_test.cc y/tensorflow/core/framework/allocator_test.cc
---- x/tensorflow/core/framework/allocator_test.cc	2023-10-19 14:25:59.524651443 +0000
-+++ y/tensorflow/core/framework/allocator_test.cc	2023-10-19 14:29:11.704743576 +0000
-@@ -17,6 +17,7 @@
- 
- #include <algorithm>
- #include <vector>
-+#include <optional>
- 
- #include "tensorflow/core/framework/typed_allocator.h"
- #include "tensorflow/core/platform/logging.h"
-@@ -33,7 +34,7 @@
- 
- static void CheckStats(Allocator* a, int64_t num_allocs, int64_t bytes_in_use,
-                        int64_t peak_bytes_in_use, int64_t largest_alloc_size) {
--  absl::optional<AllocatorStats> stats = a->GetStats();
-+  std::optional<AllocatorStats> stats = a->GetStats();
-   EXPECT_TRUE(stats);
-   if (!stats) {
-     return;
-@@ -255,7 +256,7 @@
-   EXPECT_EQ(e0.Name(), "MemoryAllocation")
-       << "XSpace: " << xspace.DebugString();
-   {
--    absl::optional<std::string> bytes_allocated, peak_bytes_in_use,
-+    std::optional<std::string> bytes_allocated, peak_bytes_in_use,
-         requested_bytes, allocation_bytes;
-     e0.ForEachStat([&](const ::tensorflow::profiler::XStatVisitor& stat) {
-       LOG(ERROR) << "STAT " << stat.Name() << ": " << stat.ToString();
-@@ -282,7 +283,7 @@
-   EXPECT_EQ(e1.Name(), "MemoryDeallocation")
-       << "XSpace: " << xspace.DebugString();
-   {
--    absl::optional<std::string> bytes_allocated, peak_bytes_in_use,
-+    std::optional<std::string> bytes_allocated, peak_bytes_in_use,
-         allocation_bytes;
-     e1.ForEachStat([&](const ::tensorflow::profiler::XStatVisitor& stat) {
-       if (stat.Name() == "bytes_allocated") {
-diff -Naurd x/tensorflow/core/framework/tracking_allocator_test.cc y/tensorflow/core/framework/tracking_allocator_test.cc
---- x/tensorflow/core/framework/tracking_allocator_test.cc	2023-10-19 14:25:59.700651525 +0000
-+++ y/tensorflow/core/framework/tracking_allocator_test.cc	2023-10-19 14:29:11.704743576 +0000
-@@ -16,6 +16,7 @@
- #include "tensorflow/core/framework/tracking_allocator.h"
- 
- #include <unordered_map>
-+#include <optional>
- 
- #include "tensorflow/core/framework/allocator.h"
- #include "tensorflow/core/platform/logging.h"
-@@ -44,7 +45,7 @@
-     EXPECT_NE(size_map_.end(), iter);
-     return iter->second;
-   }
--  absl::optional<AllocatorStats> GetStats() override { return absl::nullopt; }
-+  std::optional<AllocatorStats> GetStats() override { return std::nullopt; }
- 
-  private:
-   std::unordered_map<const void*, size_t> size_map_;
-@@ -58,7 +59,7 @@
-   }
-   void DeallocateRaw(void* ptr) override {}
-   bool TracksAllocationSizes() const override { return true; }
--  absl::optional<AllocatorStats> GetStats() override { return absl::nullopt; }
-+  std::optional<AllocatorStats> GetStats() override { return std::nullopt; }
- };
- 
- TEST(TrackingAllocatorTest, SimpleNoTracking) {
-diff -Naurd x/tensorflow/core/grappler/clusters/single_machine.cc y/tensorflow/core/grappler/clusters/single_machine.cc
---- x/tensorflow/core/grappler/clusters/single_machine.cc	2023-10-19 14:25:59.964651648 +0000
-+++ y/tensorflow/core/grappler/clusters/single_machine.cc	2023-10-19 14:29:11.704743576 +0000
-@@ -17,6 +17,7 @@
- 
- #include <atomic>
- #include <memory>
-+#include <optional>
- 
- #include "tensorflow/cc/training/queue_runner.h"
- #include "tensorflow/core/common_runtime/device.h"
-@@ -230,7 +231,7 @@
-       return Status(absl::StatusCode::kInvalidArgument,
-                     "Tracking allocation is not enabled.");
-     }
--    absl::optional<AllocatorStats> stats = allocator->GetStats();
-+    std::optional<AllocatorStats> stats = allocator->GetStats();
-     (*device_peak_memory)[device->name()] =
-         (stats ? stats->peak_bytes_in_use : 0);
-   }
-diff -Naurd x/tensorflow/core/kernels/stack.cc y/tensorflow/core/kernels/stack.cc
---- x/tensorflow/core/kernels/stack.cc	2023-10-19 14:26:01.668652437 +0000
-+++ y/tensorflow/core/kernels/stack.cc	2023-10-19 14:29:11.704743576 +0000
-@@ -18,6 +18,7 @@
- #include <limits.h>
- #include <atomic>
- #include <vector>
-+#include <optional>
- 
- #include "tensorflow/core/common_runtime/device.h"
- #include "tensorflow/core/framework/device_base.h"
-@@ -245,7 +246,7 @@
-     DeviceContext* device_ctxt = ctx->op_device_context();
-     auto device = static_cast<tensorflow::Device*>(ctx->device());
-     Allocator* allocator = device->GetAllocator(alloc_attrs);
--    absl::optional<AllocatorStats> stats = allocator->GetStats();
-+    std::optional<AllocatorStats> stats = allocator->GetStats();
-     if (stats && *stats->bytes_limit &&
-         stats->bytes_in_use > (*stats->bytes_limit * kOccupancy)) {
-       // Asynchronously copy the tensor from GPU to CPU memory.
-diff -Naurd x/tensorflow/python/tfe_wrapper.cc y/tensorflow/python/tfe_wrapper.cc
---- x/tensorflow/python/tfe_wrapper.cc	2023-10-19 14:26:10.716656639 +0000
-+++ y/tensorflow/python/tfe_wrapper.cc	2023-10-19 14:29:11.708743578 +0000
-@@ -14,6 +14,7 @@
- ==============================================================================*/
- 
- #include <memory>
-+#include <optional>
- 
- #include "Python.h"
- #include "absl/strings/match.h"
-@@ -691,7 +692,7 @@
-     tensorflow::AllocatorAttributes attrs;
-     tensorflow::Allocator* allocator = matched_device->GetAllocator(attrs);
- 
--    if (absl::optional<tensorflow::AllocatorStats> stats =
-+    if (std::optional<tensorflow::AllocatorStats> stats =
-             allocator->GetStats()) {
-       return std::map<std::string, int64_t>{{"current", stats->bytes_in_use},
-                                             {"peak", stats->peak_bytes_in_use}};
-diff -Naurd x/tensorflow/tsl/framework/allocator.h y/tensorflow/tsl/framework/allocator.h
---- x/tensorflow/tsl/framework/allocator.h	2023-10-19 14:26:15.884659044 +0000
-+++ y/tensorflow/tsl/framework/allocator.h	2023-10-19 14:29:11.708743578 +0000
-@@ -216,7 +216,7 @@
-   }
- 
-   // Fills in 'stats' with statistics collected by this allocator.
--  virtual absl::optional<AllocatorStats> GetStats() { return absl::nullopt; }
-+  virtual std::optional<AllocatorStats> GetStats() { return std::nullopt; }
- 
-   // If implemented, clears the internal stats except for the `in_use` fields
-   // and sets the `peak_bytes_in_use` to be equal to the `bytes_in_use`. Returns
-diff -Naurd x/tensorflow/tsl/framework/bfc_allocator.cc y/tensorflow/tsl/framework/bfc_allocator.cc
---- x/tensorflow/tsl/framework/bfc_allocator.cc	2023-10-19 14:26:15.900659052 +0000
-+++ y/tensorflow/tsl/framework/bfc_allocator.cc	2023-10-19 14:29:11.708743578 +0000
-@@ -1205,7 +1205,7 @@
-   return md;
- }
- 
--absl::optional<AllocatorStats> BFCAllocator::GetStats() {
-+std::optional<AllocatorStats> BFCAllocator::GetStats() {
-   mutex_lock l(lock_);
-   return stats_;
- }
-diff -Naurd x/tensorflow/tsl/framework/bfc_allocator.h y/tensorflow/tsl/framework/bfc_allocator.h
---- x/tensorflow/tsl/framework/bfc_allocator.h	2023-10-19 14:26:15.900659052 +0000
-+++ y/tensorflow/tsl/framework/bfc_allocator.h	2023-10-19 14:29:11.708743578 +0000
-@@ -22,6 +22,7 @@
- #include <string>
- #include <unordered_map>
- #include <vector>
-+#include <optional>
- 
- #include "absl/container/flat_hash_set.h"
- #include "tensorflow/tsl/framework/allocator.h"
-@@ -93,7 +94,7 @@
- 
-   int64_t AllocationId(const void* ptr) const override;
- 
--  absl::optional<AllocatorStats> GetStats() override;
-+  std::optional<AllocatorStats> GetStats() override;
- 
-   bool ClearStats() override;
- 
-diff -Naurd x/tensorflow/tsl/framework/cpu_allocator_impl.cc y/tensorflow/tsl/framework/cpu_allocator_impl.cc
---- x/tensorflow/tsl/framework/cpu_allocator_impl.cc	2023-10-19 14:26:15.928659065 +0000
-+++ y/tensorflow/tsl/framework/cpu_allocator_impl.cc	2023-10-19 14:29:11.708743578 +0000
-@@ -15,6 +15,7 @@
- 
- #include <algorithm>
- #include <atomic>
-+#include <optional>
- 
- #include "tensorflow/tsl/framework/allocator.h"
- #include "tensorflow/tsl/framework/allocator_registry.h"
-@@ -145,8 +146,8 @@
-         /*level=*/tsl::profiler::TraceMeLevel::kInfo);
-   }
- 
--  absl::optional<AllocatorStats> GetStats() override {
--    if (!cpu_allocator_collect_stats) return absl::nullopt;
-+  std::optional<AllocatorStats> GetStats() override {
-+    if (!cpu_allocator_collect_stats) return std::nullopt;
-     mutex_lock l(mu_);
-     return stats_;
-   }
-diff -Naurd x/tensorflow/tsl/framework/tracking_allocator.cc y/tensorflow/tsl/framework/tracking_allocator.cc
---- x/tensorflow/tsl/framework/tracking_allocator.cc	2023-10-19 14:26:15.968659084 +0000
-+++ y/tensorflow/tsl/framework/tracking_allocator.cc	2023-10-19 14:29:11.708743578 +0000
-@@ -152,7 +152,7 @@
-   }
- }
- 
--absl::optional<AllocatorStats> TrackingAllocator::GetStats() {
-+std::optional<AllocatorStats> TrackingAllocator::GetStats() {
-   return allocator_->GetStats();
- }
- 
-diff -Naurd x/tensorflow/tsl/framework/tracking_allocator.h y/tensorflow/tsl/framework/tracking_allocator.h
---- x/tensorflow/tsl/framework/tracking_allocator.h	2023-10-19 14:26:15.968659084 +0000
-+++ y/tensorflow/tsl/framework/tracking_allocator.h	2023-10-19 14:29:11.712743580 +0000
-@@ -17,6 +17,7 @@
- #define TENSORFLOW_TSL_FRAMEWORK_TRACKING_ALLOCATOR_H_
- 
- #include <unordered_map>
-+#include <optional>
- 
- #include "tensorflow/tsl/framework/allocator.h"
- #include "tensorflow/tsl/lib/gtl/inlined_vector.h"
-@@ -66,7 +67,7 @@
-   size_t RequestedSize(const void* ptr) const override;
-   size_t AllocatedSize(const void* ptr) const override;
-   int64_t AllocationId(const void* ptr) const override;
--  absl::optional<AllocatorStats> GetStats() override;
-+  std::optional<AllocatorStats> GetStats() override;
-   bool ClearStats() override;
- 
-   AllocatorMemoryType GetMemoryType() const override {
diff --git a/pkgs/development/python-modules/tensorflow/com_google_absl_add_log.patch b/pkgs/development/python-modules/tensorflow/com_google_absl_add_log.patch
index ebb2fb129c06..06b83bf53f02 100644
--- a/pkgs/development/python-modules/tensorflow/com_google_absl_add_log.patch
+++ b/pkgs/development/python-modules/tensorflow/com_google_absl_add_log.patch
@@ -1,7 +1,7 @@
 diff -Naurd x/third_party/absl/system.absl.base.BUILD y/third_party/absl/system.absl.base.BUILD
 --- x/third_party/absl/system.absl.base.BUILD	2023-09-17 09:12:05.499753364 +0000
 +++ y/third_party/absl/system.absl.base.BUILD	2023-09-17 09:16:01.200082822 +0000
-@@ -22,7 +22,12 @@
+@@ -22,7 +22,13 @@
  
  cc_library(
      name = "raw_logging_internal",
@@ -11,6 +11,7 @@ diff -Naurd x/third_party/absl/system.absl.base.BUILD y/third_party/absl/system.
 +        "-labsl_log_internal_conditions",
 +        "-labsl_log_internal_message",
 +        "-labsl_log_internal_nullguard",
++        "-labsl_log_internal_check_op",
 +    ],
      visibility = [
          "//absl:__subpackages__",
diff --git a/pkgs/development/python-modules/tensorflow/compute-links.patch b/pkgs/development/python-modules/tensorflow/compute-links.patch
new file mode 100644
index 000000000000..f28641230877
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow/compute-links.patch
@@ -0,0 +1,14 @@
+diff -Naurd x/tensorflow/tensorflow.bzl y/tensorflow/tensorflow.bzl
+--- x/tensorflow/tensorflow.bzl	2023-12-13 21:33:03.430643611 +0000
++++ y/tensorflow/tensorflow.bzl	2023-12-15 17:24:41.445609613 +0000
+@@ -960,8 +960,9 @@
+         outs = [src],
+         srcs = [dest],
+         output_to_bindir = 1,
+-        cmd = "ln -sf $$(realpath --relative-to=$(RULEDIR) $<) $@",
++        cmd = "ln -sf $$($(location :compute-relative.sh) $(RULEDIR) $<) $@",
+         visibility = visibility,
++        tools = [":compute-relative.sh"],
+     )
+ 
+ def _get_shared_library_name_os_version_matrix(name, per_os_targets = False, version = None):
diff --git a/pkgs/development/python-modules/tensorflow/compute-relative.sh b/pkgs/development/python-modules/tensorflow/compute-relative.sh
new file mode 100644
index 000000000000..dab051a48e0a
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow/compute-relative.sh
@@ -0,0 +1,12 @@
+#!@bash@
+base="$1/"
+target="$2"
+while true
+    do echo "$base" | grep -q / || break
+    base_component="`echo "$base" | sed s,/.*,,`"
+    target_component="`echo "$target" | sed s,/.*,,`"
+    test "X$base_component" != "X$target_component" && break
+    base="`echo "$base" | sed "s<^$base_component/<<"`"
+    target="`echo "$target" | sed "s<^$target_component/<<"`"
+done
+echo "$target"
diff --git a/pkgs/development/python-modules/tensorflow/core-rules-python-use-nix.patch b/pkgs/development/python-modules/tensorflow/core-rules-python-use-nix.patch
new file mode 100644
index 000000000000..2b6a7310cb08
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow/core-rules-python-use-nix.patch
@@ -0,0 +1,13 @@
+diff -Naurd x/WORKSPACE y/WORKSPACE
+--- x/WORKSPACE	2023-11-16 08:55:37.370373002 +0000
++++ y/WORKSPACE	2023-11-20 01:55:57.812931627 +0000
+@@ -17,6 +17,9 @@
+     sha256 = "84aec9e21cc56fbc7f1335035a71c850d1b9b5cc6ff497306f84cced9a769841",
+     strip_prefix = "rules_python-0.23.1",
+     url = "https://github.com/bazelbuild/rules_python/releases/download/0.23.1/rules_python-0.23.1.tar.gz",
++    patches = [
++        "//tensorflow:rules-python-use-nix.patch"
++    ],
+ )
+ 
+ load("@rules_python//python:repositories.bzl", "python_register_toolchains")
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 53659c8e52bc..fbc32dce05f3 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -1,15 +1,15 @@
-{ stdenv, bazel_5, buildBazelPackage, lib, fetchFromGitHub, symlinkJoin
+{ stdenv, bazel_6, buildBazelPackage, lib, fetchFromGitHub, symlinkJoin
 , addOpenGLRunpath, fetchpatch, fetchzip, linkFarm
 # Python deps
 , buildPythonPackage, pythonOlder, python
 # Python libraries
 , numpy, tensorboard, abseil-cpp, absl-py
 , packaging, setuptools, wheel, keras-preprocessing, google-pasta
-, opt-einsum, astunparse, h5py
+, opt-einsum, astunparse, h5py, ml-dtypes
 , termcolor, grpcio, six, wrapt, protobuf-python, tensorflow-estimator-bin
 , dill, flatbuffers-python, portpicker, tblib, typing-extensions
 # Common deps
-, git, pybind11, which, binutils, glibcLocales, cython, perl
+, git, pybind11, which, binutils, glibcLocales, cython, perl, clang, lndir
 # Common libraries
 , jemalloc, mpi, gast, grpc, sqlite, boringssl, jsoncpp, nsync
 , curl, snappy, flatbuffers-core, icu, double-conversion, libpng, libjpeg_turbo, giflib, protobuf-core
@@ -29,7 +29,7 @@
 , avx2Support  ? stdenv.hostPlatform.avx2Support
 , fmaSupport   ? stdenv.hostPlatform.fmaSupport
 # Darwin deps
-, Foundation, Security, cctools, llvmPackages_11
+, Foundation, Security, cctools, llvmPackages_16
 }:
 
 let
@@ -51,13 +51,13 @@ let
   # translation units, so the build fails at link time
   stdenv =
     if cudaSupport then cudaPackagesGoogle.backendStdenv
-    else if originalStdenv.isDarwin then llvmPackages_11.stdenv
+    else if originalStdenv.isDarwin then llvmPackages_16.stdenv
     else originalStdenv;
   inherit (cudaPackagesGoogle) cudatoolkit nccl;
   # use compatible cuDNN (https://www.tensorflow.org/install/source#gpu)
   # cudaPackages.cudnn led to this:
   # https://github.com/tensorflow/tensorflow/issues/60398
-  cudnnAttribute = "cudnn_8_6";
+  cudnnAttribute = "cudnn_8_7";
   cudnn = cudaPackagesGoogle.${cudnnAttribute};
   gentoo-patches = fetchzip {
     url = "https://dev.gentoo.org/~perfinion/patches/tensorflow-patches-2.12.0.tar.bz2";
@@ -103,7 +103,7 @@ let
 
   tfFeature = x: if x then "1" else "0";
 
-  version = "2.13.0";
+  version = "2.14.0";
   format = "setuptools";
   variant = lib.optionalString cudaSupport "-gpu";
   pname = "tensorflow${variant}";
@@ -207,20 +207,20 @@ let
 
   _bazel-build = buildBazelPackage.override { inherit stdenv; } {
     name = "${pname}-${version}";
-    bazel = bazel_5;
+    bazel = bazel_6;
 
     src = fetchFromGitHub {
       owner = "tensorflow";
       repo = "tensorflow";
       rev = "refs/tags/v${version}";
-      hash = "sha256-Rq5pAVmxlWBVnph20fkAwbfy+iuBNlfFy14poDPd5h0=";
+      hash = "sha256-OvYb1YkYT9xeUGz3yBRdgNd/0s4YNhXPlw7yOR7pxB0=";
     };
 
     # On update, it can be useful to steal the changes from gentoo
     # https://gitweb.gentoo.org/repo/gentoo.git/tree/sci-libs/tensorflow
 
     nativeBuildInputs = [
-      which pythonEnv cython perl protobuf-core protobuf-extra
+      which pythonEnv cython perl protobuf-core protobuf-extra clang lndir
     ] ++ lib.optional cudaSupport addOpenGLRunpath;
 
     buildInputs = [
@@ -343,19 +343,29 @@ let
         url = "https://raw.githubusercontent.com/conda-forge/tensorflow-feedstock/0a63c5a962451b4da99a9948323d8b3ed462f461/recipe/patches/0001-Omit-linking-to-layout_proto_cc-if-protobuf-linkage-.patch";
         hash = "sha256-/7buV6DinKnrgfqbe7KKSh9rCebeQdXv2Uj+Xg/083w=";
       })
+      ./fix-syslib-references.patch
+      ./pybind11-osx.patch
       ./com_google_absl_add_log.patch
-      ./absl_py_argparse_flags.patch
+      ./core-rules-python-use-nix.patch
       ./protobuf_python.patch
       ./pybind11_protobuf_python_runtime_dep.patch
       ./pybind11_protobuf_newer_version.patch
-    ] ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin") [
-      ./absl_to_std.patch
+      # the implementation from upstream using realpath breaks in the sandbox
+      ./compute-links.patch
     ];
 
     postPatch = ''
       # bazel 3.3 should work just as well as bazel 3.1
       rm -f .bazelversion
       patchShebangs .
+      sed 's,@bash@,${stdenv.shell},g' < ${./compute-relative.sh} \
+        > tensorflow/compute-relative.sh
+      chmod +x tensorflow/compute-relative.sh
+      sed \
+        -e 's,@python@,${python},g' \
+        -e 's,@python_version@,${python.version},g' \
+        < ${./rules-python-use-nix.patch} \
+        > tensorflow/rules-python-use-nix.patch
     '' + lib.optionalString (stdenv.hostPlatform.system == "x86_64-darwin") ''
       cat ${./com_google_absl_fix_macos.patch} >> third_party/absl/com_google_absl_fix_mac_and_nvcc_build.patch
     '' + lib.optionalString (!withTensorboard) ''
@@ -382,12 +392,10 @@ let
       chmod +x dummy-ldconfig/ldconfig
       export PATH="$PWD/dummy-ldconfig:$PATH"
 
+      export PYTHONPATH="${pythonEnv}/lib/${pythonEnv.libPrefix}/site-packages"
       export PYTHON_LIB_PATH="$NIX_BUILD_TOP/site-packages"
       export CC_OPT_FLAGS="${lib.concatStringsSep " " opt_flags}"
       mkdir -p "$PYTHON_LIB_PATH"
-
-      # To avoid mixing Python 2 and Python 3
-      unset PYTHONPATH
     '';
 
     configurePhase = ''
@@ -400,8 +408,6 @@ let
 
     bazelBuildFlags = [
       "--config=opt" # optimize using the flags set in the configure phase
-    ]
-    ++ lib.optionals stdenv.cc.isClang [
       "--cxxopt=-x" "--cxxopt=c++"
       "--host_cxxopt=-x" "--host_cxxopt=c++"
 
@@ -419,13 +425,13 @@ let
     fetchAttrs = {
       sha256 = {
       x86_64-linux = if cudaSupport
-        then "sha256-5VFMNHeLrUxW5RTr6EhT3pay9nWJ5JkZTGirDds5QkU="
-        else "sha256-KzgWV69Btr84FdwQ5JI2nQEsqiPg1/+TWdbw5bmxXOE=";
+        then "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+        else "sha256-MW0cdMCBTSRWzAM1+3mYf8m4TyT1iYR9GPpI5s/JHcU=";
       aarch64-linux = if cudaSupport
-        then "sha256-ty5+51BwHWE1xR4/0WcWTp608NzSAS/iiyN+9zx7/wI="
-        else "sha256-9btXrNHqd720oXTPDhSmFidv5iaZRLjCVX8opmrMjXk=";
-      x86_64-darwin = "sha256-gqb03kB0z2pZQ6m1fyRp1/Nbt8AVVHWpOJSeZNCLc4w=";
-      aarch64-darwin = "sha256-WdgAaFZU+ePwWkVBhLzjlNT7ELfGHOTaMdafcAMD5yo=";
+        then "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+        else "sha256-m+4GrkyFT/e0UViSwfPZa4kkf3AgAsNJPx30Qazqi6E=";
+      x86_64-darwin = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+      aarch64-darwin = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
     };
 
@@ -487,7 +493,8 @@ let
       maintainers = with maintainers; [ abbradar ];
       platforms = with platforms; linux ++ darwin;
       broken =
-        stdenv.isDarwin
+        #stdenv.isDarwin
+        false
         || !(xlaSupport -> cudaSupport)
         || !(cudaSupport -> builtins.hasAttr cudnnAttribute cudaPackagesGoogle)
         || !(cudaSupport -> cudaPackagesGoogle ? cudatoolkit);
@@ -499,10 +506,14 @@ let
 
 in buildPythonPackage {
   inherit version pname;
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = bazel-build.python;
 
+  patches = [
+    ./remove-keras-dependency.patch
+  ];
+
   # Adjust dependency requirements:
   # - Drop tensorflow-io dependency until we get it to build
   # - Relax flatbuffers and gast version requirements
@@ -540,6 +551,7 @@ in buildPythonPackage {
     grpcio
     h5py
     keras-preprocessing
+    ml-dtypes
     numpy
     opt-einsum
     packaging
diff --git a/pkgs/development/python-modules/tensorflow/fix-syslib-references.patch b/pkgs/development/python-modules/tensorflow/fix-syslib-references.patch
new file mode 100644
index 000000000000..beb3ec08b0e9
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow/fix-syslib-references.patch
@@ -0,0 +1,12 @@
+diff -Naurd x/tensorflow/tools/pip_package/BUILD y/tensorflow/tools/pip_package/BUILD
+--- x/tensorflow/tools/pip_package/BUILD	2023-10-14 20:09:43.001857258 +0000
++++ y/tensorflow/tools/pip_package/BUILD	2023-10-14 20:15:17.894102008 +0000
+@@ -208,7 +208,7 @@
+         "@com_google_protobuf//:LICENSE",
+         "@curl//:COPYING",
+         "@dill_archive//:LICENSE",
+-        "@flatbuffers//:LICENSE",
++        "@flatbuffers//:LICENSE.txt",
+         "@gast_archive//:PKG-INFO",
+         "@gemmlowp//:LICENSE",
+         "@libjpeg_turbo//:LICENSE.md",
diff --git a/pkgs/development/python-modules/tensorflow/pybind11-osx.patch b/pkgs/development/python-modules/tensorflow/pybind11-osx.patch
new file mode 100644
index 000000000000..bcff5972273f
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow/pybind11-osx.patch
@@ -0,0 +1,12 @@
+diff -Naurd x/third_party/systemlibs/pybind11.BUILD y/third_party/systemlibs/pybind11.BUILD
+--- x/third_party/systemlibs/pybind11.BUILD	2023-10-17 19:01:11.988196127 +0000
++++ y/third_party/systemlibs/pybind11.BUILD	2023-10-17 19:04:09.916356016 +0000
+@@ -6,3 +6,8 @@
+         "@org_tensorflow//third_party/python_runtime:headers",
+     ],
+ )
++
++config_setting(
++    name = "osx",
++    constraint_values = ["@platforms//os:osx"],
++)
diff --git a/pkgs/development/python-modules/tensorflow/remove-keras-dependency.patch b/pkgs/development/python-modules/tensorflow/remove-keras-dependency.patch
new file mode 100644
index 000000000000..2865da548aa1
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow/remove-keras-dependency.patch
@@ -0,0 +1,13 @@
+diff -Naurd x/setup.py y/setup.py
+--- x/setup.py	2023-12-01 20:07:55.694564265 +0000
++++ y/setup.py	2023-12-01 20:09:08.526682512 +0000
+@@ -121,9 +121,6 @@
+         'tensorflow_estimator >= 2.14.0, < 2.15',
+         'tf-estimator-nightly ~= 2.15.0.dev',
+     ),
+-    standard_or_nightly(
+-        'keras >= 2.14.0, < 2.15', 'keras-nightly ~= 2.15.0.dev'
+-    ),
+ ]
+ REQUIRED_PACKAGES = [p for p in REQUIRED_PACKAGES if p is not None]
+ 
diff --git a/pkgs/development/python-modules/tensorflow/rules-python-use-nix.patch b/pkgs/development/python-modules/tensorflow/rules-python-use-nix.patch
new file mode 100644
index 000000000000..1d254fe4b7ba
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow/rules-python-use-nix.patch
@@ -0,0 +1,75 @@
+diff -Naurd python/repositories.bzl python-use-nix/repositories.bzl
+--- python/repositories.bzl	2023-11-29 23:07:55.169106050 +0000
++++ python-use-nix/repositories.bzl	2023-12-01 12:00:06.746231531 +0000
+@@ -103,60 +103,22 @@
+         fail("Exactly one of (url, urls) must be set.")
+ 
+     platform = rctx.attr.platform
+-    python_version = rctx.attr.python_version
++    python_version = "@python_version@"
+     python_short_version = python_version.rpartition(".")[0]
+     release_filename = rctx.attr.release_filename
+     urls = rctx.attr.urls or [rctx.attr.url]
+ 
+-    if release_filename.endswith(".zst"):
+-        rctx.download(
+-            url = urls,
+-            sha256 = rctx.attr.sha256,
+-            output = release_filename,
+-        )
+-        unzstd = rctx.which("unzstd")
+-        if not unzstd:
+-            url = rctx.attr.zstd_url.format(version = rctx.attr.zstd_version)
+-            rctx.download_and_extract(
+-                url = url,
+-                sha256 = rctx.attr.zstd_sha256,
+-            )
+-            working_directory = "zstd-{version}".format(version = rctx.attr.zstd_version)
+-            make_result = rctx.execute(
+-                ["make", "--jobs=4"],
+-                timeout = 600,
+-                quiet = True,
+-                working_directory = working_directory,
+-            )
+-            if make_result.return_code:
+-                fail_msg = (
+-                    "Failed to compile 'zstd' from source for use in Python interpreter extraction. " +
+-                    "'make' error message: {}".format(make_result.stderr)
+-                )
+-                fail(fail_msg)
+-            zstd = "{working_directory}/zstd".format(working_directory = working_directory)
+-            unzstd = "./unzstd"
+-            rctx.symlink(zstd, unzstd)
+-
+-        exec_result = rctx.execute([
+-            "tar",
+-            "--extract",
+-            "--strip-components=2",
+-            "--use-compress-program={unzstd}".format(unzstd = unzstd),
+-            "--file={}".format(release_filename),
+-        ])
+-        if exec_result.return_code:
+-            fail_msg = (
+-                "Failed to extract Python interpreter from '{}'. ".format(release_filename) +
+-                "'tar' error message: {}".format(exec_result.stderr)
+-            )
+-            fail(fail_msg)
+-    else:
+-        rctx.download_and_extract(
+-            url = urls,
+-            sha256 = rctx.attr.sha256,
+-            stripPrefix = rctx.attr.strip_prefix,
++    lndir_result = rctx.execute([
++        "lndir",
++        "@python@",
++        ".",
++    ])
++    if lndir_result.return_code:
++        fail_msg = (
++            "Failed to link Python interpreter from '{}'. ".format("@python@") +
++            "'lndir' error message: {}".format(lndir_result.stderr)
+         )
++        fail(fail_msg)
+ 
+     patches = rctx.attr.patches
+     if patches:
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a33be73fdec2..5e09b59c8da2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13941,6 +13941,24 @@ self: super: with self; {
       protobufTF = pkgs.protobuf_21.override {
         abseil-cpp = pkgs.abseil-cpp;
       };
+      ml-dtypesTF = (self.ml-dtypes.overrideAttrs (
+        oldAttrs: rec {
+          # recent versions deprecated float8_e4m3b11
+          version = "0.1.0";
+          src = pkgs.fetchFromGitHub {
+            owner = "jax-ml";
+            repo = "ml_dtypes";
+            rev = "v${version}";
+            hash = "sha256-3rs48WtXAfP5g15j8BDSd0ee+c6CPy+OTfUB3HLgPm8=";
+            fetchSubmodules = true;
+          };
+          postPatch = oldAttrs.postPatch + ''
+            substituteInPlace pyproject.toml \
+              --replace "pybind11~=2.10.0" "pybind11" \
+              --replace "setuptools~=67.6.0" "setuptools"
+          '';
+        })
+      );
       grpcTF = (pkgs.grpc.overrideAttrs (
         oldAttrs: rec {
           # nvcc fails on recent grpc versions, so we use the latest patch level
@@ -13990,7 +14008,9 @@ self: super: with self; {
     protobuf-python = compat.protobuf-pythonTF;
     grpc = compat.grpcTF;
     grpcio = compat.grpcioTF;
+    ml-dtypes = compat.ml-dtypesTF;
     tensorboard = compat.tensorboardTF;
+    clang = pkgs.clang_16;
   };
 
   tensorflow-datasets = callPackage ../development/python-modules/tensorflow-datasets { };
