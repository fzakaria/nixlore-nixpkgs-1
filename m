From: "Someone Serge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] imgui: add a test for the cmake rules
Date: Fri, 12 Apr 2024 19:09:17 +0000
Message-ID: <303682.patch.8983234b564a@nixpkgs.nixlore.dev>
In-Reply-To: <303682@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682/commits/8983234b564a21202000daec757efa8fcd3b54c0
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/imgui/default.nix  |  4 +
 .../libraries/imgui/demo/CMakeLists.txt       | 11 +++
 .../libraries/imgui/demo/default.nix          | 19 +++++
 pkgs/development/libraries/imgui/demo/demo.cc | 85 +++++++++++++++++++
 4 files changed, 119 insertions(+)
 create mode 100644 pkgs/development/libraries/imgui/demo/CMakeLists.txt
 create mode 100644 pkgs/development/libraries/imgui/demo/default.nix
 create mode 100644 pkgs/development/libraries/imgui/demo/demo.cc

diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
index bfa049d6144c..3034eb321c32 100644
--- a/pkgs/development/libraries/imgui/default.nix
+++ b/pkgs/development/libraries/imgui/default.nix
@@ -114,6 +114,10 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "IMGUI_USE_WCHAR32" IMGUI_USE_WCHAR32)
   ];
 
+  passthru.tests = {
+    demo = callPackage ./demo { };
+  };
+
   meta = with lib; {
     # These flags haven't been tested:
     broken =
diff --git a/pkgs/development/libraries/imgui/demo/CMakeLists.txt b/pkgs/development/libraries/imgui/demo/CMakeLists.txt
new file mode 100644
index 000000000000..53f48c3c72d5
--- /dev/null
+++ b/pkgs/development/libraries/imgui/demo/CMakeLists.txt
@@ -0,0 +1,11 @@
+project(ImguiDemo LANGUAGES CXX)
+cmake_minimum_required(VERSION 3.20)
+
+add_executable(demo ./demo.cc)
+
+find_package(imgui REQUIRED)
+find_package(glfw3 REQUIRED)
+find_package(OpenGL REQUIRED)
+target_link_libraries(demo PRIVATE imgui glfw OpenGL::GL)
+
+install(TARGETS demo RUNTIME DESTINATION bin)
diff --git a/pkgs/development/libraries/imgui/demo/default.nix b/pkgs/development/libraries/imgui/demo/default.nix
new file mode 100644
index 000000000000..cc55dddc2174
--- /dev/null
+++ b/pkgs/development/libraries/imgui/demo/default.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  imgui,
+  glew,
+}:
+
+stdenv.mkDerivation {
+  pname = "${imgui.pname}-demo";
+  inherit (imgui) version;
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ (imgui.override { IMGUI_BUILD_GLFW_BINDING = true; }) ];
+
+  src = ./.;
+
+  meta.mainProgram = "demo";
+}
diff --git a/pkgs/development/libraries/imgui/demo/demo.cc b/pkgs/development/libraries/imgui/demo/demo.cc
new file mode 100644
index 000000000000..eaf21a273cc5
--- /dev/null
+++ b/pkgs/development/libraries/imgui/demo/demo.cc
@@ -0,0 +1,85 @@
+#include <GLFW/glfw3.h>
+#include <cstdlib>
+#include <iostream>
+
+#include <imgui.h>
+#include <imgui_impl_glfw.h>
+#include <imgui_impl_opengl3.h>
+
+template <typename T> class Finally {
+private:
+  T f;
+
+public:
+  Finally(T f) : f(std::move(f)) {}
+  virtual ~Finally() { f(); }
+
+  Finally(Finally &) = delete;
+  Finally(Finally &&) = delete;
+};
+
+template <typename T> void abort(const T &msg) {
+  std::cerr << msg << std::endl;
+  std::abort();
+}
+
+void glfwPrintAbort(int error, const char *msg) { abort(msg); }
+
+int main(int argc, char *argv[]) {
+  glfwSetErrorCallback(glfwPrintAbort);
+  if (!glfwInit()) {
+    abort("glfwInit() failed");
+  }
+  Finally delGlfw([]() { glfwTerminate(); });
+
+  glfwWindowHint(GLFW_RESIZABLE, GL_TRUE);
+  glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
+  glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 2);
+  glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);
+  glfwWindowHint(GLFW_OPENGL_FORWARD_COMPAT, GL_TRUE);
+
+  const auto width = 768;
+  const auto height = 512;
+  const char title[] = "imgui demo";
+  GLFWwindow *window = glfwCreateWindow(width, height, title, nullptr, nullptr);
+  Finally delWindow([&]() { glfwDestroyWindow(window); });
+  glfwMakeContextCurrent(window);
+
+  IMGUI_CHECKVERSION();
+  ImGui::CreateContext();
+  ImGui_ImplGlfw_InitForOpenGL(window, true);
+  ImGui_ImplOpenGL3_Init("#version 150");
+  ImGui::StyleColorsDark();
+
+  Finally delImgui([]() {
+    ImGui_ImplOpenGL3_Shutdown();
+    ImGui_ImplGlfw_Shutdown();
+    ImGui::DestroyContext();
+  });
+
+  while (!glfwWindowShouldClose(window)) {
+
+    glfwPollEvents();
+    glClearColor(.45f, .55f, .6f, 1.0f);
+    glClear(GL_COLOR_BUFFER_BIT);
+
+    Finally endGlfwFrame([&window]() {
+      int dispWidth, dispHeight;
+      glfwGetFramebufferSize(window, &dispWidth, &dispHeight);
+      glViewport(0, 0, dispWidth, dispHeight);
+      glfwSwapBuffers(window);
+    });
+
+    ImGui_ImplOpenGL3_NewFrame();
+    ImGui_ImplGlfw_NewFrame();
+    ImGui::NewFrame();
+    Finally endFrame([]() {
+      ImGui::Render();
+      ImGui_ImplOpenGL3_RenderDrawData(ImGui::GetDrawData());
+    });
+
+    if (ImGui::Begin("A window", nullptr)) {
+    }
+    ImGui::End();
+  }
+}
