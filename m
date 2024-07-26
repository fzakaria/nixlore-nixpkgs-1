From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] thrift: 0.18.1 -> 0.20.0
Date: Fri, 26 Jul 2024 08:00:07 +0000
Message-ID: <296770.c2252189117@nixpkgs.nixlore.dev>
In-Reply-To: <296770@nixpkgs.nixlore.dev>
References: <296770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296770#issuecomment-2252189117
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please `git am` this commit to fix cross and static builds:
```patch
From 4163bfa593bfefe2d5b74b646bba638a9305f5b0 Mon Sep 17 00:00:00 2001
From: Tobias Mayer <tobim@fastmail.fm>
Date: Thu, 25 Jul 2024 22:04:41 +0200
Subject: [PATCH] thrift: fix cross

---
 pkgs/by-name/th/thrift/package.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
index 2686aa181b18..c638b6bd3d1e 100644
--- a/pkgs/by-name/th/thrift/package.nix
+++ b/pkgs/by-name/th/thrift/package.nix
@@ -9,6 +9,7 @@
 , cmake
 , pkg-config
 , bison
+, pkgsBuildHost
 , flex
 , glibcLocales
 , nix-update-script
@@ -27,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cwFTcaNHq8/JJcQxWSelwAGOLvZHoMmjGV3HBumgcWo=";
   };
 
+  strictDeps = true;
+
   # Workaround to make the Python wrapper not drop this package:
   # pythonFull.buildEnv.override { extraLibs = [ thrift ]; }
   pythonPath = [];
@@ -36,17 +39,15 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     flex
     pkg-config
-    python3
-    python3.pkgs.setuptools
+    (python3.pythonOnBuildForHost.withPackages (ps: [
+      ps.setuptools
+      ps.tornado
+      ps.twisted
+    ]))
   ];
 
   buildInputs = [
     boost
-  ] ++ lib.optionals (!static) [
-    (python3.withPackages (ps: [
-      ps.tornado
-      ps.twisted
-    ]))
   ];
 
   propagatedBuildInputs = [
@@ -77,16 +78,13 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_JAVASCRIPT" false)
     (lib.cmakeBool "BUILD_NODEJS" false)
-
-    # FIXME: Fails to link in static mode with undefined reference to
-    # `boost::unit_test::unit_test_main(bool (*)(), int, char**)'
-    (lib.cmakeBool "BUILD_TESTING" (!static))
     (lib.cmakeBool "WITH_STATIC_LIB" static)
+    (lib.cmakeBool "Boost_USE_STATIC_LIBS" static)
     (lib.cmakeBool "OPENSSL_USE_STATIC_LIBS" static)
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DTHRIFT_COMPILER=${pkgsBuildHost.thrift}/bin/thrift"
   ];
 
-  doCheck = !static;
-
   nativeCheckInputs = [
     glibcLocales
   ];
-- 
2.45.2

```
With the above change applied:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  32 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist
- python311Packages.apache-beam
- python311Packages.apache-beam.dist
- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.haystack-ai
- python311Packages.haystack-ai.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.outlines
- python311Packages.outlines.dist
- python311Packages.vllm
- python311Packages.vllm.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.apache-beam
- python312Packages.apache-beam.dist
- python312Packages.haystack-ai
- python312Packages.haystack-ai.dist
- python312Packages.openllm
- python312Packages.openllm.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.vllm
- python312Packages.vllm.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist

  186 packages failed to build:

- apacheHttpdPackages.mod_tile
- cloudcompare
- entwine
- gdal (python312Packages.gdal)
- gmt
- gnuradio3_8
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.grnet
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.osmosdr.dev
- gnuradio3_8Packages.rds
- gplates
- grass
- jetbrains.mps
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mysql-workbench
- octavePackages.mapping
- open-interpreter (python312Packages.open-interpreter)
- open-interpreter.dist (python312Packages.open-interpreter.dist)
- open-webui
- open-webui.dist
- openorienteering-mapper
- paraview
- pdal
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.chromadb
- python311Packages.chromadb.dist
- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.dask-ml
- python311Packages.dask-ml.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.django-bootstrap5
- python311Packages.django-bootstrap5.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.gdal
- python311Packages.geodatasets
- python311Packages.geodatasets.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.graphrag
- python311Packages.graphrag.dist
- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist
- python311Packages.inequality
- python311Packages.inequality.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.layoutparser
- python311Packages.layoutparser.dist
- python311Packages.libpysal
- python311Packages.libpysal.dist
- python311Packages.mapclassify
- python311Packages.mapclassify.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.mmengine
- python311Packages.mmengine.dist
- python311Packages.momepy
- python311Packages.momepy.dist
- python311Packages.morecantile
- python311Packages.morecantile.dist
- python311Packages.open-interpreter
- python311Packages.open-interpreter.dist
- python311Packages.optimum
- python311Packages.optimum.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.pandas-stubs
- python311Packages.pandas-stubs.dist
- python311Packages.pdfplumber
- python311Packages.pdfplumber.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.pyogrio
- python311Packages.pyogrio.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.rio-tiler
- python311Packages.rio-tiler.dist
- python311Packages.rioxarray
- python311Packages.rioxarray.dist
- python311Packages.tinygrad
- python311Packages.tinygrad.dist
- python311Packages.vector
- python311Packages.vector.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python311Packages.ydata-profiling
- python311Packages.ydata-profiling.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.vector
- python312Packages.vector.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python312Packages.ydata-profiling
- python312Packages.ydata-profiling.dist
- qgis
- qgis-ltr
- qmapshack
- qradiolink
- saga
- sumo
- t-rex
- udig
- vpv
- whisper-ctranslate2
- whisper-ctranslate2.dist

  339 packages built:

- arrow-cpp
- arrow-glib
- datatrove
- datatrove.dist
- dbx
- dbx.dist
- gnss-sdr
- gnuradio
- gnuradio3_9
- gnuradio3_9Packages.grnet
- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.jcef
- jetbrains.jcef.unpacked
- jetbrains.jdk
- jetbrains.jdk.debug
- jetbrains.phpstorm
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside
- libretranslate (python312Packages.libretranslate)
- libretranslate.dist (python312Packages.libretranslate.dist)
- mlflow-server
- mlflow-server.dist
- mokuro
- mokuro.dist
- parquet-tools
- parquet-tools.dist
- pentestgpt
- pentestgpt.dist
- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.anthropic
- python311Packages.anthropic.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.autofaiss
- python311Packages.autofaiss.dist
- python311Packages.awkward
- python311Packages.awkward.dist
- python311Packages.awswrangler
- python311Packages.awswrangler.dist
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.cohere
- python311Packages.cohere.dist
- python311Packages.correctionlib
- python311Packages.correctionlib.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.dask-awkward
- python311Packages.dask-awkward.dist
- python311Packages.dask-expr
- python311Packages.dask-expr.dist
- python311Packages.databricks-sql-connector
- python311Packages.databricks-sql-connector.dist
- python311Packages.datafusion
- python311Packages.datafusion.dist
- python311Packages.datasets
- python311Packages.datasets.dist
- python311Packages.datashader
- python311Packages.datashader.dist
- python311Packages.datashaper
- python311Packages.datashaper.dist
- python311Packages.db-dtypes
- python311Packages.db-dtypes.dist
- python311Packages.dbt-bigquery
- python311Packages.dbt-bigquery.dist
- python311Packages.deltalake
- python311Packages.deltalake.dist
- python311Packages.dvc-hdfs
- python311Packages.dvc-hdfs.dist
- python311Packages.embedding-reader
- python311Packages.embedding-reader.dist
- python311Packages.evaluate
- python311Packages.evaluate.dist
- python311Packages.fastembed
- python311Packages.fastembed.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.google-cloud-bigquery
- python311Packages.google-cloud-bigquery.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.influxdb3-python
- python311Packages.influxdb3-python.dist
- python311Packages.instructor
- python311Packages.instructor.dist
- python311Packages.intake
- python311Packages.intake-parquet
- python311Packages.intake-parquet.dist
- python311Packages.intake.dist
- python311Packages.jupysql
- python311Packages.jupysql.dist
- python311Packages.lancedb
- python311Packages.lancedb.dist
- python311Packages.langchain
- python311Packages.langchain-azure-dynamic-sessions
- python311Packages.langchain-azure-dynamic-sessions.dist
- python311Packages.langchain-community
- python311Packages.langchain-community.dist
- python311Packages.langchain-core
- python311Packages.langchain-core.dist
- python311Packages.langchain-huggingface
- python311Packages.langchain-huggingface.dist
- python311Packages.langchain-mongodb
- python311Packages.langchain-mongodb.dist
- python311Packages.langchain-openai
- python311Packages.langchain-openai.dist
- python311Packages.langchain-text-splitters
- python311Packages.langchain-text-splitters.dist
- python311Packages.langchain.dist
- python311Packages.langgraph
- python311Packages.langgraph.dist
- python311Packages.langsmith
- python311Packages.langsmith.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.litellm
- python311Packages.litellm.dist
- python311Packages.llmx
- python311Packages.llmx.dist
- python311Packages.manga-ocr
- python311Packages.manga-ocr.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.mlflow
- python311Packages.mlflow.dist
- python311Packages.mplhep
- python311Packages.mplhep.dist
- python311Packages.open-clip-torch
- python311Packages.open-clip-torch.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.pins
- python311Packages.pins.dist
- python311Packages.pyarrow
- python311Packages.pyarrow.dist
- python311Packages.pylance
- python311Packages.pylance.dist
- python311Packages.pymilvus
- python311Packages.pymilvus.dist
- python311Packages.qcodes
- python311Packages.qcodes-contrib-drivers
- python311Packages.qcodes-contrib-drivers.dist
- python311Packages.qcodes.dist
- python311Packages.recordlinkage
- python311Packages.recordlinkage.dist
- python311Packages.rerun-sdk
- python311Packages.rerun-sdk.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python311Packages.streamlit
- python311Packages.streamlit.dist
- python311Packages.streamz
- python311Packages.streamz.dist
- python311Packages.tokenizers
- python311Packages.tokenizers.dist
- python311Packages.torchinfo
- python311Packages.torchinfo.dist
- python311Packages.transformers
- python311Packages.transformers.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python311Packages.uproot
- python311Packages.uproot.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.anthropic
- python312Packages.anthropic.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.autofaiss
- python312Packages.autofaiss.dist
- python312Packages.awkward
- python312Packages.awkward.dist
- python312Packages.awswrangler
- python312Packages.awswrangler.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.cohere
- python312Packages.cohere.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.ctranslate2
- python312Packages.ctranslate2.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-expr
- python312Packages.dask-expr.dist
- python312Packages.dask-ml
- python312Packages.dask-ml.dist
- python312Packages.datafusion
- python312Packages.datafusion.dist
- python312Packages.datasets
- python312Packages.datasets.dist
- python312Packages.datashaper
- python312Packages.datashaper.dist
- python312Packages.db-dtypes
- python312Packages.db-dtypes.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.deltalake
- python312Packages.deltalake.dist
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.embedding-reader
- python312Packages.embedding-reader.dist
- python312Packages.evaluate
- python312Packages.evaluate.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.google-cloud-bigquery
- python312Packages.google-cloud-bigquery.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.influxdb3-python
- python312Packages.influxdb3-python.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.intake-parquet
- python312Packages.intake-parquet.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.langchain
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.litellm
- python312Packages.litellm.dist
- python312Packages.llmx
- python312Packages.llmx.dist
- python312Packages.manga-ocr
- python312Packages.manga-ocr.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.pins
- python312Packages.pins.dist
- python312Packages.pyarrow
- python312Packages.pyarrow.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pymilvus
- python312Packages.pymilvus.dist
- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python312Packages.recordlinkage
- python312Packages.recordlinkage.dist
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.streamz
- python312Packages.streamz.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.tokenizers
- python312Packages.tokenizers.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- pytrainer
- pytrainer.dist
- quickemu
- quickgui
- rclip
- rclip.dist
- samba4Full
- samba4Full.dev
- samba4Full.man
- shell-gpt
- shell-gpt.dist
- thrift
- visidata
- visidata.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

Re-run with reduced `max-cores`:
Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist
- worldengine-cli
- worldengine-cli.dist

  14 packages failed to build:

- apacheHttpdPackages.mod_tile
- gnuradio3_8
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.grnet
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.osmosdr.dev
- gnuradio3_8Packages.rds
- jetbrains.mps
- open-interpreter
- open-interpreter.dist
- qradiolink
- whisper-ctranslate2
- whisper-ctranslate2.dist

  104 packages built:

- arrow-cpp
- arrow-glib
- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man
- cloudcompare
- datatrove
- datatrove.dist
- dbx
- dbx.dist
- entwine
- gdal
- gmt
- gnss-sdr
- gnuradio
- gnuradio3_9
- gnuradio3_9Packages.grnet
- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gplates
- grass
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.jcef
- jetbrains.jcef.unpacked
- jetbrains.jdk
- jetbrains.jdk.debug
- jetbrains.phpstorm
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside
- libretranslate
- libretranslate.dist
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mlflow-server
- mlflow-server.dist
- mokuro
- mokuro.dist
- mysql-workbench
- octavePackages.mapping
- open-webui
- open-webui.dist
- openorienteering-mapper
- paraview
- parquet-tools
- parquet-tools.dist
- pdal
- pentestgpt
- pentestgpt.dist
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- pytrainer
- pytrainer.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- qgis
- qgis-ltr
- qmapshack
- quickemu
- quickgui
- rclip
- rclip.dist
- saga
- samba4Full
- samba4Full.dev
- samba4Full.man
- shell-gpt
- shell-gpt.dist
- streamlit
- streamlit.dist
- sumo
- t-rex
- thrift
- udig
- visidata
- visidata.dist
- vpv
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
