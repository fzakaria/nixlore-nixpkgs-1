From: "nathan-gs" <nathan-gs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ebusd: update to 24.1 and add new log facility option ("device")
Date: Mon, 24 Mar 2025 18:43:08 +0000
Message-ID: <391842.c2749088869@nixpkgs.nixlore.dev>
In-Reply-To: <391842@nixpkgs.nixlore.dev>
References: <391842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391842#issuecomment-2749088869
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch should be:
```
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -179,16 +179,11 @@
 add_subdirectory(src/lib/knx)
 add_subdirectory(src/tools)
 
-if(EXISTS "${ROOT}/etc/debian_version")
-  install(FILES ${CMAKE_SOURCE_DIR}/contrib/debian/default/ebusd DESTINATION /etc/default/)
-  install(FILES ${CMAKE_SOURCE_DIR}/contrib/debian/init.d/ebusd DESTINATION /etc/init.d/)
-  install(FILES ${CMAKE_SOURCE_DIR}/contrib/debian/systemd/ebusd.service DESTINATION /lib/systemd/system/)
-endif()
 if(HAVE_MQTT)
   FILE(GLOB MQTT_CFG_FILES "${CMAKE_SOURCE_DIR}/contrib/etc/ebusd/mqtt-*.cfg")
-  install(FILES ${MQTT_CFG_FILES} DESTINATION /etc/ebusd/)
+  install(FILES ${MQTT_CFG_FILES} DESTINATION ${CMAKE_INSTALL_SYSCONFDIR}/ebusd/)
 endif(HAVE_MQTT)
 if(HAVE_KNX)
   FILE(GLOB KNX_CFG_FILES "${CMAKE_SOURCE_DIR}/contrib/etc/ebusd/knx*.cfg")
-  install(FILES ${KNX_CFG_FILES} DESTINATION /etc/ebusd/)
+  install(FILES ${KNX_CFG_FILES} DESTINATION ${CMAKE_INSTALL_SYSCONFDIR}/ebusd/)
 endif(HAVE_KNX)
```

Then it builds and ebusd works for me
