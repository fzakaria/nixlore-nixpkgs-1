From: "Someone Serge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] imgui.tests.demo: use an example from upstream
Date: Fri, 12 Apr 2024 19:09:18 +0000
Message-ID: <303682.patch.7f8d9a6987df@nixpkgs.nixlore.dev>
In-Reply-To: <303682@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682/commits/7f8d9a6987df889e36507cc3cc23dd4ebecf5cd9
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/imgui/default.nix  |  6 +-
 .../libraries/imgui/demo/CMakeLists.txt       |  2 +-
 .../libraries/imgui/demo/default.nix          | 18 +++-
 pkgs/development/libraries/imgui/demo/demo.cc | 85 -------------------
 4 files changed, 19 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/development/libraries/imgui/demo/demo.cc

diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
index 3034eb321c32..20008046bbc5 100644
--- a/pkgs/development/libraries/imgui/default.nix
+++ b/pkgs/development/libraries/imgui/default.nix
@@ -114,8 +114,10 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "IMGUI_USE_WCHAR32" IMGUI_USE_WCHAR32)
   ];
 
-  passthru.tests = {
-    demo = callPackage ./demo { };
+  passthru = {
+    tests = {
+      demo = callPackage ./demo { };
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/imgui/demo/CMakeLists.txt b/pkgs/development/libraries/imgui/demo/CMakeLists.txt
index 53f48c3c72d5..9345dd9897a9 100644
--- a/pkgs/development/libraries/imgui/demo/CMakeLists.txt
+++ b/pkgs/development/libraries/imgui/demo/CMakeLists.txt
@@ -1,7 +1,7 @@
 project(ImguiDemo LANGUAGES CXX)
 cmake_minimum_required(VERSION 3.20)
 
-add_executable(demo ./demo.cc)
+add_executable(demo ./main.cpp)
 
 find_package(imgui REQUIRED)
 find_package(glfw3 REQUIRED)
diff --git a/pkgs/development/libraries/imgui/demo/default.nix b/pkgs/development/libraries/imgui/demo/default.nix
index cc55dddc2174..a250155758aa 100644
--- a/pkgs/development/libraries/imgui/demo/default.nix
+++ b/pkgs/development/libraries/imgui/demo/default.nix
@@ -3,17 +3,27 @@
   stdenv,
   cmake,
   imgui,
-  glew,
 }:
 
 stdenv.mkDerivation {
   pname = "${imgui.pname}-demo";
   inherit (imgui) version;
 
+  src = "${imgui.src}/examples/example_glfw_opengl3";
+  postPatch = ''
+    rm Makefile*
+    cp ${./CMakeLists.txt} CMakeLists.txt
+  '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ (imgui.override { IMGUI_BUILD_GLFW_BINDING = true; }) ];
 
-  src = ./.;
-
-  meta.mainProgram = "demo";
+  meta = with lib; {
+    description = "Standalone ImPlot Demos";
+    homepage = "https://github.com/ocornut/imgui/tree/master/examples/example_glfw_opengl3";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SomeoneSerge ];
+    mainProgram = "demo";
+    platforms = lib.platforms.linux;
+  };
 }
diff --git a/pkgs/development/libraries/imgui/demo/demo.cc b/pkgs/development/libraries/imgui/demo/demo.cc
deleted file mode 100644
index eaf21a273cc5..000000000000
--- a/pkgs/development/libraries/imgui/demo/demo.cc
+++ /dev/null
@@ -1,85 +0,0 @@
-#include <GLFW/glfw3.h>
-#include <cstdlib>
-#include <iostream>
-
-#include <imgui.h>
-#include <imgui_impl_glfw.h>
-#include <imgui_impl_opengl3.h>
-
-template <typename T> class Finally {
-private:
-  T f;
-
-public:
-  Finally(T f) : f(std::move(f)) {}
-  virtual ~Finally() { f(); }
-
-  Finally(Finally &) = delete;
-  Finally(Finally &&) = delete;
-};
-
-template <typename T> void abort(const T &msg) {
-  std::cerr << msg << std::endl;
-  std::abort();
-}
-
-void glfwPrintAbort(int error, const char *msg) { abort(msg); }
-
-int main(int argc, char *argv[]) {
-  glfwSetErrorCallback(glfwPrintAbort);
-  if (!glfwInit()) {
-    abort("glfwInit() failed");
-  }
-  Finally delGlfw([]() { glfwTerminate(); });
-
-  glfwWindowHint(GLFW_RESIZABLE, GL_TRUE);
-  glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
-  glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 2);
-  glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);
-  glfwWindowHint(GLFW_OPENGL_FORWARD_COMPAT, GL_TRUE);
-
-  const auto width = 768;
-  const auto height = 512;
-  const char title[] = "imgui demo";
-  GLFWwindow *window = glfwCreateWindow(width, height, title, nullptr, nullptr);
-  Finally delWindow([&]() { glfwDestroyWindow(window); });
-  glfwMakeContextCurrent(window);
-
-  IMGUI_CHECKVERSION();
-  ImGui::CreateContext();
-  ImGui_ImplGlfw_InitForOpenGL(window, true);
-  ImGui_ImplOpenGL3_Init("#version 150");
-  ImGui::StyleColorsDark();
-
-  Finally delImgui([]() {
-    ImGui_ImplOpenGL3_Shutdown();
-    ImGui_ImplGlfw_Shutdown();
-    ImGui::DestroyContext();
-  });
-
-  while (!glfwWindowShouldClose(window)) {
-
-    glfwPollEvents();
-    glClearColor(.45f, .55f, .6f, 1.0f);
-    glClear(GL_COLOR_BUFFER_BIT);
-
-    Finally endGlfwFrame([&window]() {
-      int dispWidth, dispHeight;
-      glfwGetFramebufferSize(window, &dispWidth, &dispHeight);
-      glViewport(0, 0, dispWidth, dispHeight);
-      glfwSwapBuffers(window);
-    });
-
-    ImGui_ImplOpenGL3_NewFrame();
-    ImGui_ImplGlfw_NewFrame();
-    ImGui::NewFrame();
-    Finally endFrame([]() {
-      ImGui::Render();
-      ImGui_ImplOpenGL3_RenderDrawData(ImGui::GetDrawData());
-    });
-
-    if (ImGui::Begin("A window", nullptr)) {
-    }
-    ImGui::End();
-  }
-}
