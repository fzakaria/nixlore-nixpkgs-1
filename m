From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cal3d: init at 0.120
Date: Tue, 17 Sep 2024 20:58:48 +0000
Message-ID: <342637.patch.97f7e8fa0180@nixpkgs.nixlore.dev>
In-Reply-To: <342637@nixpkgs.nixlore.dev>
References: <342637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342637/commits/97f7e8fa018092f0c4683902cc47960c212533ae
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/cal3d/fix-boolean-ptr-conversion.patch | 259 ++++++++++++++++++
 pkgs/by-name/ca/cal3d/package.nix             |  67 +++++
 pkgs/by-name/ca/cal3d/remove-auto-ptr.patch   |  22 ++
 3 files changed, 348 insertions(+)
 create mode 100644 pkgs/by-name/ca/cal3d/fix-boolean-ptr-conversion.patch
 create mode 100644 pkgs/by-name/ca/cal3d/package.nix
 create mode 100644 pkgs/by-name/ca/cal3d/remove-auto-ptr.patch

diff --git a/pkgs/by-name/ca/cal3d/fix-boolean-ptr-conversion.patch b/pkgs/by-name/ca/cal3d/fix-boolean-ptr-conversion.patch
new file mode 100644
index 000000000000..44fa37e18b13
--- /dev/null
+++ b/pkgs/by-name/ca/cal3d/fix-boolean-ptr-conversion.patch
@@ -0,0 +1,259 @@
+diff --git a/src/cal3d/loader.cpp b/src/cal3d/loader.cpp
+index 005296f..9032810 100644
+--- a/src/cal3d/loader.cpp
++++ b/src/cal3d/loader.cpp
+@@ -1308,7 +1308,7 @@ CalCoreKeyframe* CalLoader::loadCoreKeyframe(
+   if(!dataSrc.ok())
+   {
+     dataSrc.setError();
+-    return false;
++    return 0;
+   }
+ 
+   // allocate a new core keyframe instance
+@@ -1928,11 +1928,11 @@ CalCoreSubmesh *CalLoader::loadCoreSubmesh(CalDataSource& dataSrc, int version)
+       CalCoreSubMorphTarget * morphTarget = new CalCoreSubMorphTarget();
+       if( !morphTarget ) {
+          dataSrc.setError();
+-         return false;
++         return 0;
+       }
+       if( !morphTarget->reserve(vertexCount) ) {
+          dataSrc.setError();
+-         return false;
++         return 0;
+       }
+ 
+       std::string morphName;
+@@ -1974,7 +1974,7 @@ CalCoreSubmesh *CalLoader::loadCoreSubmesh(CalDataSource& dataSrc, int version)
+             }
+             if( ! dataSrc.ok() ) {
+                dataSrc.setError();
+-               return false;
++               return 0;
+             }
+ 
+             morphTarget->setBlendVertex(blendVertI, Vertex);
+diff --git a/src/cal3d/xmlformat.cpp b/src/cal3d/xmlformat.cpp
+index 2e882ac..ec11444 100644
+--- a/src/cal3d/xmlformat.cpp
++++ b/src/cal3d/xmlformat.cpp
+@@ -89,16 +89,16 @@ static inline bool TexCoordFromXml( cal3d::TiXmlElement * texcoord, char const *
+   CalCoreMesh * pCoreMesh, CalCoreSubmesh * pCoreSubmesh)
+ {
+   if( !ValidateTag(texcoord, tag, pCoreMesh, pCoreSubmesh) ) {
+-    return false;
++    return 0;
+   }
+   cal3d::TiXmlNode * node = texcoord->FirstChild();
+   if( !ValidateTag(node, NULL, pCoreMesh, pCoreSubmesh) ) {
+-    return false;
++    return 0;
+   }
+   cal3d::TiXmlText* texcoorddata = node->ToText();
+   if(!ValidateTag(texcoorddata , NULL, pCoreMesh, pCoreSubmesh))
+   {
+-    return false;
++    return 0;
+   }
+ 
+   ReadPair( texcoorddata->Value(), &texCoord->u, &texCoord->v );
+@@ -362,13 +362,13 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+      if(stricmp(firstChild->Attribute("MAGIC"),Cal::SKELETON_XMLFILE_EXTENSION)!=0)
+      {
+         CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+      }
+ 
+      if(atoi(firstChild->Attribute("VERSION")) < Cal::EARLIEST_COMPATIBLE_FILE_VERSION )
+      {
+         CalError::setLastError(CalError::INCOMPATIBLE_FILE_VERSION, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+      }
+ 
+      skeleton = firstChild->NextSiblingElement();
+@@ -382,7 +382,7 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+   if(!skeleton || stricmp(skeleton->Value(),"SKELETON")!=0)
+   {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-      return false;
++      return 0;
+   }
+ 
+   // allocate a new core skeleton instance
+@@ -408,7 +408,7 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+     if(stricmp(bone->Value(),"BONE")!=0)
+     {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+     }
+ 
+     std::string strName=bone->Attribute("NAME");
+@@ -433,7 +433,7 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+     if(!translation || stricmp( translation->Value(),"TRANSLATION")!=0)
+     {
+       CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-      return false;
++      return 0;
+     }
+ 
+     float tx, ty, tz;
+@@ -442,13 +442,13 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+     if(!node)
+     {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+     }
+     cal3d::TiXmlText* translationdata = node->ToText();
+     if(!translationdata)
+     {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+     }
+     str.clear();
+     str.str("");
+@@ -461,7 +461,7 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+     if(!rotation || stricmp(rotation->Value(),"ROTATION")!=0)
+     {
+       CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-      return false;
++      return 0;
+     }
+ 
+     float rx, ry, rz, rw;
+@@ -470,13 +470,13 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+     if(!node)
+     {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+     }
+     cal3d::TiXmlText* rotationdata = node->ToText();
+     if(!rotationdata)
+     {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+     }
+     str.clear();
+     str.str("");
+@@ -490,7 +490,7 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+     if(!rotation || stricmp(translationBoneSpace->Value(),"LOCALTRANSLATION")!=0)
+     {
+       CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-      return false;
++      return 0;
+     }
+ 
+     float txBoneSpace, tyBoneSpace, tzBoneSpace;
+@@ -499,13 +499,13 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+     if(!node)
+     {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+     }
+     cal3d::TiXmlText* translationBoneSpacedata = node->ToText();
+     if(!translationBoneSpacedata)
+     {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+     }
+     str.clear();
+     str.str("");
+@@ -518,7 +518,7 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+     if(!rotationBoneSpace || stricmp(rotationBoneSpace->Value(),"LOCALROTATION")!=0)
+     {
+       CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-      return false;
++      return 0;
+     }
+ 
+     float rxBoneSpace, ryBoneSpace, rzBoneSpace, rwBoneSpace;
+@@ -527,13 +527,13 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+     if(!node)
+     {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+     }
+     cal3d::TiXmlText* rotationBoneSpacedata = node->ToText();
+     if(!rotationBoneSpacedata)
+     {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+     }
+     str.clear();
+     str.str("");
+@@ -546,7 +546,7 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+     if(!parent ||stricmp(parent->Value(),"PARENTID")!=0)
+     {
+       CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-      return false;
++      return 0;
+     }
+ 
+ 
+@@ -556,13 +556,13 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+     if(!node)
+     {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+     }
+     cal3d::TiXmlText* parentid = node->ToText();
+       if(!parentid)
+     {
+     CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+     }
+     parentId = atoi(parentid->Value());
+ 
+@@ -610,20 +610,20 @@ CalCoreSkeletonPtr CalLoader::loadXmlCoreSkeleton(cal3d::TiXmlDocument & doc)
+       if(stricmp(child->Value(),"CHILDID")!=0)
+       {
+         CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+       }
+ 
+       cal3d::TiXmlNode *node= child->FirstChild();
+       if(!node)
+       {
+         CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+       }
+       cal3d::TiXmlText* childid = node->ToText();
+       if(!childid)
+       {
+         CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+       }
+ 
+       int childId = atoi(childid->Value());
+@@ -1058,13 +1058,13 @@ CalCoreAnimatedMorph *CalLoader::loadXmlCoreAnimatedMorph(cal3d::TiXmlDocument &
+      if(stricmp(firstChild->Attribute("MAGIC"),Cal::ANIMATEDMORPH_XMLFILE_EXTENSION)!=0)
+      {
+         CalError::setLastError(CalError::INVALID_FILE_FORMAT, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+      }
+ 
+      if(atoi(firstChild->Attribute("VERSION")) < Cal::EARLIEST_COMPATIBLE_FILE_VERSION )
+      {
+         CalError::setLastError(CalError::INCOMPATIBLE_FILE_VERSION, __FILE__, __LINE__, strFilename);
+-        return false;
++        return 0;
+      }
+ 
+      animatedMorph = firstChild->NextSiblingElement();
diff --git a/pkgs/by-name/ca/cal3d/package.nix b/pkgs/by-name/ca/cal3d/package.nix
new file mode 100644
index 000000000000..95c8c4b74651
--- /dev/null
+++ b/pkgs/by-name/ca/cal3d/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  freeglut,
+  glew,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cal3d";
+  version = "0.120"; # actually 0.12.0
+
+  src = fetchFromGitHub {
+    owner = "mp3butcher";
+    repo = "Cal3D";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-974pqfgLBmEEC3/jNwP+fa4ENDTEBkqbffnbKrBcBfc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/cal3d";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  patches = [
+    # return `0` instead of `false` in some places
+    ./fix-boolean-ptr-conversion.patch
+
+    # std::auto_ptr was removed in favour of std::unique_ptr
+    ./remove-auto-ptr.patch
+  ];
+
+  postPatch = ''
+    sed -i "/AM_USE_UNITTESTCPP/d" configure.in
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    freeglut
+    glew
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.cc.isClang [
+      "-Wno-error=narrowing"
+    ]
+  );
+
+  meta = {
+    changelog = "https://github.com/mp3butcher/Cal3D/blob/${finalAttrs.src.rev}/cal3d/ChangeLog";
+    description = "3D character animation library";
+    homepage = "https://mp3butcher.github.io/Cal3D";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ca/cal3d/remove-auto-ptr.patch b/pkgs/by-name/ca/cal3d/remove-auto-ptr.patch
new file mode 100644
index 000000000000..cc0b8202f1b5
--- /dev/null
+++ b/pkgs/by-name/ca/cal3d/remove-auto-ptr.patch
@@ -0,0 +1,22 @@
+diff --git a/src/cal3d/loader.cpp b/src/cal3d/loader.cpp
+index 005296f..9ece0c0 100644
+--- a/src/cal3d/loader.cpp
++++ b/src/cal3d/loader.cpp
+@@ -1135,7 +1135,7 @@ CalCoreBone *CalLoader::loadCoreBones(CalDataSource& dataSrc, int version)
+   }
+ 
+   // allocate a new core bone instance
+-  std::auto_ptr<CalCoreBone> pCoreBone( new(std::nothrow) CalCoreBone(strName) );
++  std::unique_ptr<CalCoreBone> pCoreBone( new(std::nothrow) CalCoreBone(strName) );
+   if(pCoreBone.get() == 0)
+   {
+     CalError::setLastError(CalError::MEMORY_ALLOCATION_FAILED, __FILE__, __LINE__);
+@@ -1760,7 +1760,7 @@ CalCoreSubmesh *CalLoader::loadCoreSubmesh(CalDataSource& dataSrc, int version)
+ 	}
+ 
+ 	// allocate a new core submesh instance
+-	std::auto_ptr<CalCoreSubmesh> pCoreSubmesh( new(std::nothrow) CalCoreSubmesh() );
++	std::unique_ptr<CalCoreSubmesh> pCoreSubmesh( new(std::nothrow) CalCoreSubmesh() );
+ 	if(pCoreSubmesh.get() == 0)
+ 	{
+ 		CalError::setLastError(CalError::MEMORY_ALLOCATION_FAILED, __FILE__, __LINE__);
